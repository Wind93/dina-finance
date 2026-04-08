# frozen_string_literal: true


class RedisInitializer
  class << self
    def get_redis(url)
      Redis.new(url: url, timeout: 10)
    end
  end
end

REDIS_URL = ENV["REDIS_URL"] || "redis://localhost:6379"

# supporting cache on API side
CACHE_API_URL = ENV["REDIS_URL_CACHE"]

RedisCache = RedisInitializer.get_redis(CACHE_API_URL || REDIS_URL)

Sidekiq.configure_server do |config|
  config.redis = { url: ENV['REDIS_URL'] }
end
