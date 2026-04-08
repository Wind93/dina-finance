# frozen_string_literal: true

class Expiration
  CACHE_USER_DETAILS = (ENV["CACHE_USER_DETAILS"] || 30).to_i.minutes
end
