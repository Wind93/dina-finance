# frozen_string_literal: true

require "sidekiq/web"

module SidekiqRoutes
  def self.extended(router)
    router.instance_exec do
      mount Sidekiq::Web => "/sidekiq"
    end
  end
end
