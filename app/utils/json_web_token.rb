# frozen_string_literal: true

#
class JsonWebToken
  # secret to encode and decode token
  HMAC_SECRET = ENV["SECRET_KEY_BASE"] || Rails.application.credentials.secret_key_base
  EXPIRED_TIME = ENV["JWT_EXPIRED_TIME"]

  def self.encode(payload, exp = 24.hours.from_now)
    raise ArgumentError.new(I18n.t("jwt_token.invalid_user_id")) unless payload.has_key?(:user_id)
    raise ArgumentError.new(I18n.t("jwt_token.invalid_type")) unless payload.has_key?(:type)
    # set expiry to 24 hours from creation time
    payload[:exp] = EXPIRED_TIME.present? ? (Time.now.to_i + EXPIRED_TIME.to_i) : exp.to_i
    user_id = payload[:user_id]
    type = payload[:type]

    # sign token with application secret
    token = JWT.encode(payload, HMAC_SECRET)
    # Save token to allowlist
    AllowlistJwt.create!({ user_id: user_id, token: token, token_type: type, exp: Time.at(payload[:exp]) })

    token
  end

  def self.decode(token, source = nil)
    # get payload; first index in decoded Array
    body = JWT.decode(token, HMAC_SECRET, true, { verify_expiration: false })[0]
    JWT::Verify.verify_expiration(body, {})
    HashWithIndifferentAccess.new body
    # rescue from all decode errors
  rescue JWT::ExpiredSignature => e
    case source
    when JwtToken::SOURCE[:withdrawal_confirm], JwtToken::SOURCE[:withdrawal_cancel]
      HashWithIndifferentAccess.new(body).merge(token_expired: true)
    else
      raise ErrorHandlers::ExpiredSignature, I18n.t("errors.confirm_token_expired")
    end
  rescue JWT::DecodeError => e
    # raise custom error to be handled by custom handler
    case source
    when JwtToken::SOURCE[:withdrawal_confirm]
      message = I18n.t("payment.confirmed.invalid_token", support_link: Configs::Email.get_value("support_center_link"))
    when JwtToken::SOURCE[:withdrawal_cancel]
      message = I18n.t("payment.cancel.invalid_token", support_link: Configs::Email.get_value("support_center_link"))
    else
      message = I18n.t("errors.invalid_token")
    end
    raise ErrorHandlers::InvalidToken, message
  end
end
