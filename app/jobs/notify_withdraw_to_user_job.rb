# frozen_string_literal: true

class NotifyWithdrawToUserJob
  include Sidekiq::Job
  sidekiq_options queue: "send_email"

  def perform(transaction_id)
    transaction = Transaction.find_by(id: transaction_id)
    return unless transaction

    user = Sso::UserService.new(transaction.user_id).fetch_user_data
    UserMailer.notify_confirm_withdraw(user, transaction).deliver_now
  end
end
