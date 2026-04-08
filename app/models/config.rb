# frozen_string_literal: true

class Config < ApplicationRecord
  after_update :clear_cache

  enum :value_type, { string: 0, numeric: 1, json: 2, array: 3 }

  scope :public_configs, -> { where(is_secret: false) }

  class << self
    def get_value(name)
      config = with_cache "#{self.name}/#{name}" do
        find_by!(name: name)
      end

      return config.value.to_s if config.is_secret || config.string?

      return JSON.parse config.value if config.json?

      return config.value.split(',') if config.array?

      config.value.to_d
    end

    private

    def with_cache(key, expires_in = Default::CONFIG_CACHE_EXPIRE)
      Rails.cache.fetch(key, expires_in: expires_in) do
        yield
      end
    end
  end

  private

  def clear_cache
    Rails.cache.delete "#{type}/#{name_previously_was}"
  end
end
