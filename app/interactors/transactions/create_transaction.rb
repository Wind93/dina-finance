# frozen_string_literal: true

class Transactions::CreateTransaction
  include Interactor

  def call
    # Validate balance
    check_balance
    # Create transaction
    context.transaction = create_transaction
    # Lock balance if withdrawal
    context.bank_account.lock!.lock_balance!(context.receive_amount, context.transaction.id) if withdrawal?
  end

  private

  def withdrawal?
    context.params[:s_type] == "withdraw"
  end

  def deposit?
    context.params[:s_type] == "deposit"
  end

  def check_balance
    if withdrawal?
      context.fail!(message: "Insufficient balance for withdrawal") if context.bank_account.balance < context.receive_amount
    end
  end

  def create_transaction
    Transaction.create!(
      context.params.to_h.merge({
                                  receive_amount: context.receive_amount,
                                  occurred_at: Time.now.utc,
                                  currency_rate: context.currency_rate })
    )
  end
end
