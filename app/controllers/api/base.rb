# frozen_string_literal: true

module Api
  class Base < Grape::API
    format :json
    version "v1", using: :accept_version_header
    content_type :json, "application/json"

    mount Api::V1::Base
  end
end
