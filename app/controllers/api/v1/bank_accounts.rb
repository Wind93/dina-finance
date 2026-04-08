# frozen_string_literal: true

class Api::V1::BankAccounts < Api::V1::Base
  before do
    if (%w[PUT PATCH DELETE] & env["api.endpoint"].options[:method]).present? || route.params["id"].present?
      load_bank_account
    end
  end

  helpers do
    def load_bank_account
      @bank_account = BankAccount.find_by!(id: params[:id], user_id: current_user.id)
    end
  end

  resource :bank_accounts do
    desc "Create a bank account"
    params do
      requires :account_number, type: String, desc: "Account number", length: { min: 5, max: 20 }
      requires :account_holder, type: String, desc: "Account holder name", length: { max: 100 }
      requires :bank_id, type: String, desc: "Bank name", length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
      requires :expired_date, type: Date, desc: "Expired date YYYY-MM-DD", coerce_with: DateCoercer
      requires :card_type, type: String, desc: "Card type", values: BankAccount.card_types.keys
      requires :balance, type: BigDecimal, desc: "Balance", allow_blank: false, length: { max: 10_000_000_000 }, values: ->(v) { v > 0 }
    end
    post do
      bank_account = BankAccount.new(params)
      bank_account.user_id = current_user.id
      if bank_account.save
        present_success(Api::Entities::BankAccountEntity.represent(bank_account).as_json)
      else
        present_error(message: bank_account.errors.full_messages, status: 422)
      end
    end

    desc "List user bank accounts"
    params do
      optional :page, type: Integer, desc: "Page number", default: 1
      optional :per_page, type: Integer, desc: "Items per page", default: 25, values: 1..100
      optional :search, type: String, desc: "Search query"
      optional :filters, type: Hash do
        optional :bank_id, type: String, desc: "Filter by bank id", length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
        optional :status, type: String, values: BankAccount.statuses.keys, desc: "Filter by status"
        optional :card_type, type: String, values: BankAccount.card_types.keys, desc: "Filter by card type"
      end
    end
    get do
      bank_accounts = BankAccount.where(user_id: current_user.id).fetch_page(params)
      present_paginated(bank_accounts, entity: Api::Entities::BankAccountEntity)
    end

    desc "Update a bank account"
    params do
      requires :id, type: String, desc: "Bank account id", length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
      optional :account_number, type: String, desc: "Account number", length: { min: 5, max: 20 }
      optional :account_holder, type: String, desc: "Account holder name", length: { max: 100 }
      optional :expired_date, type: Date, desc: "Expired date YYYY-MM-DD", coerce_with: DateCoercer
      optional :card_type, type: String, desc: "Card type", values: BankAccount.card_types.keys
      optional :status, type: String, values: BankAccount.statuses.keys
    end
    put "/:id" do
      if @bank_account.update(declared(params, include_missing: false).except(:id))
        present_success(Api::Entities::BankAccountEntity.represent(bank_account).as_json)
      else
        present_error(message: @bank_account.errors.full_messages, status: 422)
      end
    end

    desc "Delete a bank account"
    params do
      requires :id, type: String, desc: "Bank account id", length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
    end
    delete "/:id" do
      if @bank_account.destroy
        present_success(message: "Bank account deleted successfully")
      else
        present_error(message: bank_account.errors.full_messages, status: 422)
      end
    end

    desc "Show a bank account"
    params do
      requires :id, type: String, desc: "Bank account id", length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
    end
    get "/:id" do
      present_success(Api::Entities::BankAccountEntity.represent(@bank_account).as_json)
    end
  end
end
