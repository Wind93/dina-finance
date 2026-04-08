# frozen_string_literal: true

class DateCoercer
  def self.call(value)
    Date.parse(value)
  rescue ArgumentError, TypeError
    raise Grape::Exceptions::Validation, params: [ "expired_date" ], message: "must be a valid date (YYYY-MM-DD)"
  end
end
