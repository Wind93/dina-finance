# frozen_string_literal: true

class Transactions::NotifyUser
  include Interactor

  def call
    if context.transaction.withdraw?
      NotifyWithdrawToUserJob.perform_async(context.transaction.id)
    end
  end
end
