  # frozen_string_literal: true

  module FetchPage
    extend ActiveSupport::Concern

    module ClassMethods
      def filter(filtering_params)
        results = self.where(nil)
        filtering_params.each do |key, value|
          results = results.public_send(key, value) if value.present?
        end
        results
      end

      def filter_by_params(params)
        if params.present?
          filters = format_filter_data(params)
          return where(filters)
        end
        where nil
      end

      def fetch_page(options = {})
        q           = options.fetch(:q, false)
        filters     = options.fetch(:filters, nil)
        includes    = options.fetch(:includes, nil)
        collections = self
        collections = includes(includes) if includes
        collections = collections.filter_by_params(format_filter_data(filters)) if filters.present?
        collections = collections.search_by(q) if q

        sort_fields = options.fetch(:sort_fields, nil)
        sort_fields = { updated_at: :desc } if sort_fields.blank?
        order       = format_sort_fields(sort_fields).map { |field, direction| "#{field} #{direction}" }.join(",")
        collections = collections.order(order)

        page_options  = options[:page].to_i.positive? ? options[:page].to_i : 1
        per_options   = options[:per].to_i.positive? ? options[:per].to_i : 25
        per_options   = 100 if per_options > 100
        collections.page(page_options).per(per_options)
      end

      def format_filter_data(filters)
        data = {}
        filters.each do |key, value|
          next if column_names.exclude?(key.to_s)
          if self.defined_enums.keys.include?(key)
            is_valid_single_keyword = self.send(key.pluralize).keys.include?(value)
            is_valid_multiple_keywords = (value - self.send(key.pluralize).keys).empty? rescue nil
            data[key] = value if is_valid_single_keyword || is_valid_multiple_keywords
          else
            value     = value.to_i if self.column_for_attribute(key).type == :integer
            value     = value.to_d if self.column_for_attribute(key).type == :decimal
            value     = JSON.parse(remove_sql_comments(value)) if value.is_a?(String)
            data[key] = value
          end
        rescue
          data[key] = remove_sql_comments(filters[key])
        end
        data
      end

      def format_sort_fields(sort_fields)
        fields_out_of_criteria = sort_fields.keys.map(&:to_s) - column_names
        sort_fields            = sort_fields.reject { |field, direction| fields_out_of_criteria.include?(field) }
        sort_fields.map { |field, direction| [ field, [ :asc, :desc ].include?(direction.to_sym) ? direction : :asc ] }.to_h
      end

      private

      def remove_sql_comments(value)
        value.remove("/*").remove("*/").remove("//")
      end
    end
  end
