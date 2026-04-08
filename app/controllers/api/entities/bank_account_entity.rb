# frozen_string_literal: true

class Api::Entities::BankAccountEntity < Grape::Entity
  expose :id
  expose :account_number
  expose :account_holder
  expose :bank_id
  expose :expired_date
  expose :status
  expose :created_at
  expose :updated_at
  expose :balance
end
