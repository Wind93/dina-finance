# frozen_string_literal: true

class Sso::AuthenticationService < Sso::BaseService

  def get_hook_token
    response = sign_in(FINANCE_EMAIL, FINANCE_PASSWORD)
    response = JSON.parse(response.body)
    response.dig("data", "access_token")
  end

  private

  def sign_in(login, password)
    payload = {
      "user": {
        "login": login,
        "password": password
      }
    }
    RestClient.post("#{SSO_API_ENDPOINT}/api/users/sign_in", payload.to_json, headers)
  end
end
