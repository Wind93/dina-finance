# frozen_string_literal: true

class Sso::UserService < Sso::BaseService
  attr_reader :user_id

  def initialize(user_id)
    @user_id = user_id
  end

  def fetch_user_data(is_censored = true)
    data = Rails.cache.fetch(key_cache_user_detail(user_id), expires_in: ::Expiration::CACHE_USER_DETAILS) do
      make_request_fetch_user
    end

    data[:email] = "***" if is_censored && data.present?
    data
  end

  private

  def make_request_fetch_user
    response = RestClient::Request.execute(
      method: :get,
      url: "#{SSO_HOOK_ENDPOINT}/hook/users/#{user_id}",
      headers: headers_with_token(hook_token),
    )
    return {} unless response.body.present?

    JSON.parse(response)["data"].with_indifferent_access
  end

  def hook_token
    @hook_token ||= Sso::AuthenticationService.new.get_hook_token
  end
end
