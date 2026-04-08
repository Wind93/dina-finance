# frozen_string_literal: true

#
module CacheUtils
  extend self

  def key_cache_user_detail(user_id)
    "user_detail_#{user_id}"
  end
end
