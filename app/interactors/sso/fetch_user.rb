# frozen_string_literal: true

class Sso::FetchUser
  include Interactor

  def call
    sso_service = SsoService.new(context.sso_token)
    user_data = sso_service.fetch_user_data

    if user_data
      context.user = User.find_or_initialize_by(email: user_data[:email])
      context.user.name = user_data[:name]
      context.user.save! if context.user.changed?
    else
      context.fail!(error: "Invalid SSO token or user not found")
    end
  end
end
