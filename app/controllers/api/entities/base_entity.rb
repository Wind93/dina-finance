# frozen_string_literal: true

module Api::Entities
  class BaseEntity < Grape::Entity
    # self.hash_access = :to_s
    expose :status
    expose :message
    expose :data
  end
end
