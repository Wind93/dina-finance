# frozen_string_literal: true

module Api::Errors
  class ErrorFormatter
    def self.call(message, backtrace, options, env)
      {
        status: :error,
        message: message[:message],
        code: message[:code] || options[:status],
        data: message[:data]
      }.to_json
    end
  end
end
