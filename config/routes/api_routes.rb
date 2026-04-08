# frozen_string_literal: true

module ApiRoutes
  def self.extended(router)
    router.instance_exec do
      mount Api::Base => '/api'
    end
  end
end
