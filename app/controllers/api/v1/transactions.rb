# frozen_string_literal: true

class Api::V1::Transactions < Api::V1::Base
  before do
    if ((%w[PUT PATCH DELETE] & env['api.endpoint'].options[:method]).present?) || route.params["id"].present?
      load_transaction
    end
  end

  helpers do
    def load_transaction
      @bank_account = Transaction.find_by!(id: params[:id], user_id: current_user.id)
    end

    def bank_account
      @bank_account ||= BankAccount.find_by!(id: params[:bank_account_id], user_id: current_user.id)
    end
  end

  resource :transactions do
    desc 'Create a transaction'
    params do
      requires :bank_account_id, type: String, desc: 'Bank account id', length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
      requires :amount, type: BigDecimal, desc: 'Amount', length: { max: 10_000_000_000 }, values: ->(v) { v > 0 }
      requires :s_type, type: String, values: Transaction.s_types.keys, default: 'deposit'
      optional :currency, type: String, values: Transaction.currencies.keys, default: 'vnd'
    end
    post do
      result = Transactions::ExecuteTransaction.call(params: params, user: current_user, bank_account: bank_account)
      if result.success?
        present result.transaction, with: Api::Entities::TransactionEntity
      else
        error!({ errors: result.errors }, 422)
      end
    end

    desc 'List user transactions'
    params do
      optional :page, type: Integer, desc: 'Page number', default: 1
      optional :per_page, type: Integer, desc: 'Items per page', default: 25, values: 1..100
      optional :search, type: String, desc: 'Search query'
      optional :filters, type: Hash do
        optional :s_type, type: String, values: Transaction.s_types.keys, desc: 'Filter by transaction type'
        optional :status, type: String, values: Transaction.statuses.keys, desc: 'Filter by status'
        optional :currency, type: String, values: Transaction.currencies.keys, desc: 'Filter by currency'
        optional :date_from, type: DateTime, desc: 'Filter from date'
        optional :date_to, type: DateTime, desc: 'Filter to date'
      end
    end
    get do
      transactions = Transaction.where(user_id: current_user.id).fetch_page(params)
      present_paginated transactions, entity: Api::Entities::TransactionEntity
    end

    desc 'Update a transaction'
    params do
      requires :id, type: String, desc: 'Transaction id', length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
      optional :amount, type: BigDecimal, desc: 'Amount', length: { max: 10_000_000_000 }, values: ->(v) { v > 0 }
      optional :s_type, type: String, values: Transaction.s_types.keys, default: 'deposit'
      optional :status, type: String, values: Transaction.statuses.keys, default: 'success'
      optional :currency, type: String, values: Transaction.currencies.keys, default: 'vnd'
      optional :transaction_code, type: String, desc: 'Transaction code', length: { maximum: 30 }
      optional :metadata, type: Hash
      optional :description, type: String, desc: 'Description'
      optional :occurred_at, type: DateTime, desc: 'Occurred at', default: -> { DateTime.now.utc }
    end
    put '/:id' do
      @transaction.assign_attributes(params)

      if transaction.save
        present transaction, with: Api::Entities::TransactionEntity
      else
        error!({ errors: transaction.errors.full_messages }, 422)
      end
    end

    desc 'Delete a transaction'
    params do
      requires :id, type: String, desc: 'Transaction id', length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
    end
    delete '/:id' do
      if @transaction.destroy
        { message: 'Transaction deleted successfully' }
      else
        error!({ errors: transaction.errors.full_messages }, 422)
      end
    end

    desc 'Show a transaction'
    params do
      requires :id, type: String, desc: 'Transaction id', length: { is: 36 }, regexp: Api::Helpers::AuthHelpers::UUID_REGEX
    end
    get '/:id' do
      present @transaction, with: Api::Entities::TransactionEntity
    end
  end
end
