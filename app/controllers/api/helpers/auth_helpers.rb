# frozen_string_literal: true

module Api
  module Helpers
    module AuthHelpers
      extend Grape::API::Helpers

      UUID_REGEX = /^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-5][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$/

      def jwt_token
        auth = headers['Authorization']
        return nil if auth.blank?
        auth.split(' ').last
      end

      def current_user
        @current_user ||= verify_token
      end

      def authenticate_user!
        raise Api::Errors::Unauthorized unless current_user
      end

      def detect_user(access_token, sso_public_key = ENV["SSO_PUBLIC_KEY"])
        rsa     = OpenSSL::PKey::RSA.new(sso_public_key)
        options = { algorithm: "RS256", verify_jti: true }
        payload = JWT.decode(access_token, rsa, true, options).first
        {
          id:         payload["user_id"],
          email:      payload["email"],
          first_name: payload["first_name"],
          last_name:  payload["last_name"]
        }
      end

      def verify_token
        user_data = detect_user jwt_token
        OpenStruct.new(user_data)
      rescue JWT::DecodeError => e
        raise ErrorHandlers::InvalidToken
      rescue Exception => e
        raise e
      end
    end
  end
end

