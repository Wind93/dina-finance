# frozen_string_literal: true

# app/errors/api_errors.rb
module ErrorHandlers
  extend ActiveSupport::Concern

  class Unauthorized < StandardError; end

  class Forbidden < StandardError; end

  class InvalidToken < StandardError; end

  class Unprocessable < StandardError; end

  class ExpiredSignature < StandardError; end

  included do

    # Validate errors from Grape params
    rescue_from Grape::Exceptions::ValidationErrors do |e|
      error!(
        {
          message: e.full_messages.join(', '),
          code: 422,
          data: nil
        },
        422
      )
    end

    rescue_from ErrorHandlers::Unauthorized do |e|
      error!({ message: "Unauthorized", code: 401, data: nil }, 401)
    end

    rescue_from ErrorHandlers::Forbidden do |e|
      error!({ message: "Forbidden", code: 403, data: nil }, 403)
    end

    # JWT gem specific errors
    rescue_from JWT::ExpiredSignature do |_e|
      error!({ message: "Token has expired", code: 401, data: nil }, 401)
    end

    rescue_from InvalidToken do |_e|
      error!({ message: "Invalid token", code: 401, data: nil }, 401)
    end
    # ActiveRecord not found
    rescue_from ActiveRecord::RecordNotFound do |e|
      error!(
        {
          message: "Record not found",
          code: 404,
          data: nil
        },
        404
      )
    end

    # Invalid record (validation fails)
    rescue_from ActiveRecord::RecordInvalid do |e|
      error!(
        {
          message: e.record.errors.full_messages.join(", "),
          code: 422,
          data: nil
        },
        422
      )
    end

    rescue_from Unprocessable do |e|
      error!(
        {
          message: e.message,
          code: 422,
          data: nil
        },
        422
      )
    end

    # Strong params error / TypeError
    rescue_from TypeError do |e|
      error!(
        {
          message: "Invalid parameter type",
          code: 400,
          data: nil
        },
        400
      )
    end

    # RuntimeError / StandardError fallback
    rescue_from :all do |e|
      # Log full error for debugging (not shown to client)
      Rails.logger.error e.message
      Rails.logger.error e.backtrace.join("\n")

      error!(
        {
          message: "Internal server error",
          code: 500,
          data: nil
        },
        500
      )
    end

    def handle_authentication_error(e)
      error!({ message: e.message, code: 401, data: nil }, 401)
    end

  end
end
