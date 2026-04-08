class UserMailer < ApplicationMailer
  def notify_confirm_withdraw(user, transaction)
    @user = user
    @confirm_withdrawal = create_url(transaction.id, user.id, action: :confirm_withdrawal)
    @cancel_withdrawal = create_url(transaction.id, user.id, action: :cancel_withdrawal)
    mail(
      to: @user.email,
      subject: "Welcome to our system!"
    )
  end

  def create_url(transaction_id, user_id, action: action)
    payload = {
      transaction_id: transaction_id,
      user_id: user_id
    }

    token = JsonWebToken.encode(payload)
    language = user.language.present? ? user.language : I18n.locale
    UrlRedirector.client_url_with_params(action, { token: token, lang: language })
  end
end
