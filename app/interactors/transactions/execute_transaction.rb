# frozen_string_literal: true

class Transactions::ExecuteTransaction
  include Interactor::Organizer

  organize Transactions::ValidateTransaction, Transactions::CreateTransaction,
           Transactions::UpdateBankAccountBalance, Transactions::NotifyUser
end
