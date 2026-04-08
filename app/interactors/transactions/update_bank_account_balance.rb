# frozen_string_literal: true

class Transactions::UpdateBankAccountBalance
  include Interactor

  def call
    event_data = { source_object_id: context.transaction.id }
    if context.transaction.deposit?
      context.bank_account.lock!.change_balance!(context.transaction.receive_amount, "transaction_deposit",
                                           event_data: event_data)
    end
  end
end
