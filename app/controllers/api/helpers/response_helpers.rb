# frozen_string_literal: true

module Api
  module Helpers
    module ResponseHelpers

      # Success pagination (already exists)
      def present_paginated(collection, entity:)
        paginated = Api::Entities::PaginatedEntity.represent(
          { total_items: collection.total_count,
            total_pages: collection.total_pages,
            previous_page: collection.prev_page,
            next_page: collection.next_page,
            items: collection.map { |item| entity.represent(item) } }
        ).as_json

        present({
                  status: :ok,
                  message: "success",
                  data: paginated
                }, with: Api::Entities::BaseEntity)

      end

      def present_success(data = {}, message: "success")
        present(
          {
            status: :ok,
            message: message,
            data: data
          },
          with: Api::Entities::BaseEntity
        )
      end

      # Standard API Error Response
      def present_error(message:, status: 400, code: nil, data: nil)
        error!(
          {
            status: :error,
            message: message,
            code: code || status,
            data: data
          },
          status
        )
      end

    end
  end
end
