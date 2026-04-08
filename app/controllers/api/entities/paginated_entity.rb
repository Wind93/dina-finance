# frozen_string_literal: true

module Api
  module Entities
    class PaginatedEntity < Grape::Entity
      expose :total_items
      expose :total_pages
      expose :previous_page
      expose :next_page

      expose :items
    end
  end
end
