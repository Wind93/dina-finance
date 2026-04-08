# frozen_string_literal: true

class Expiration
  CACHE_USER_DETAILS = (ENV["CACHE_USER_DETAILS"] || 30).to_i.minutes
end

class Default
  CONFIG_CACHE_EXPIRE = (ENV["CONFIG_CACHE_EXPIRE"] || 60).to_i.minutes
end
