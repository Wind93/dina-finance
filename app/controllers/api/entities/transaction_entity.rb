# frozen_string_literal: true

class Api::Entities::TransactionEntity < Grape::Entity
  expose :id
  expose :bank_account_id
  expose :s_type
  expose :description
  expose :status
  expose :amount
  expose :currency
  expose :transaction_code
  expose :metadata
  expose :occurred_at
  expose :created_at
  expose :updated_at
end
