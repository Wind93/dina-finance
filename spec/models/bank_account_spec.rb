require 'rails_helper'

RSpec.describe BankAccount, type: :model do
  let(:bank) { create(:bank) }
  let(:bank_account) { build(:bank_account, bank: bank) }

  describe 'validations' do
    it 'is valid with valid attributes' do
      expect(bank_account).to be_valid
    end

    #   it 'is not valid without an account number' do
    #     bank_account.account_number = nil
    #     expect(bank_account).not_to be_valid
    #   end
    #
    #   it 'is not valid without an account holder' do
    #     bank_account.account_holder = nil
    #     expect(bank_account).not_to be_valid
    #   end
    #
    #   it 'is not valid with a duplicate account number for the same bank' do
    #     create(:bank_account, bank: bank, account_number: bank_account.account_number)
    #     expect(bank_account).not_to be_valid
    #   end
    #
    #   it 'is not valid if expired date is in the past' do
    #     bank_account.expired_date = Date.yesterday
    #     expect(bank_account).not_to be_valid
    #   end
    #
    #   it 'is valid if expired date is in the future' do
    #     bank_account.expired_date = Date.tomorrow
    #     expect(bank_account).to be_valid
    #   end
    #
    #   it 'is valid if expired date is blank' do
    #     bank_account.expired_date = nil
    #     expect(bank_account).to be_valid
    #   end
    #
    #   it 'is not valid if expired date is not a date' do
    #     bank_account.expired_date = "invalid date"
    #     expect(bank_account).not_to be_valid
    #   end
    # end
    #
    # describe 'associations' do
    #   it 'belongs to a bank' do
    #     expect(bank_account.bank).to eq(bank)
    #   end
    # end
    #
    # describe 'enums' do
    #   it 'has a status enum with active and inactive' do
    #     expect(BankAccount.statuses.keys).to include('active', 'inactive')
    #   end
    #
    #   it 'has a card_type enum with credit, debit, prepaid, and atm' do
    #     expect(BankAccount.card_types.keys).to include('credit', 'debit', 'prepaid', 'atm')
    #   end
  end
end
