# frozen_string_literal: true

class BankAccountLog < ApplicationRecord
  belongs_to :bank_account

  validates :amount, :old_balance, :new_balance, presence: true
end
