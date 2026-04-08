# frozen_string_literal: true

class Api::V1::Base < Grape::API
  include ::ErrorHandlers

  helpers ::Api::Helpers::AuthHelpers
  helpers ::Api::Helpers::ResponseHelpers

  before do
    authenticate_user!
  end

  mount Api::V1::BankAccounts
  mount Api::V1::Transactions
  mount Api::V1::Home
end
