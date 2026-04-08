# frozen_string_literal: true

module Api
  module V1
    class Home < Api::V1::Base
      # helpers Api::Helpers::AuthHelpers
      get "/ping" do
        { message: "pong v1" }
      end
    end
  end
end
