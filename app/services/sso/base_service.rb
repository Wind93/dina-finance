# frozen_string_literal: true

class Sso::BaseService
  attr_reader :lang

  SSO_HOOK_ENDPOINT = ENV["SSO_HOOK_URL"].freeze
  SSO_API_ENDPOINT = ENV["SSO_API_URL"].freeze
  FINANCE_EMAIL = ENV["FINANCE_EMAIL"].freeze
  FINANCE_PASSWORD = ENV["FINANCE_PASSWORD"].freeze

  def initialize(lang = "en")
    @lang = lang
  end

  private

  def headers
    {
      "X-API-VERSION" => "v1",
      "Content-Type" => "application/json",
      "Accept" => "application/json",
      "Accept-Language" => lang
    }
  end

  def headers_with_token(token)
    headers.merge("Authorization" => token)
  end
end
