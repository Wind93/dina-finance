# frozen_string_literal: true

class Transactions::ValidateTransaction
  include Interactor

  def call
    context.currency_rate = external_currency_rate(context.params[:currency])
    context.receive_amount = context.params[:amount] * context.currency_rate
  end

  private

  def external_currency_rate(currency)
    # Simulate fetching currency rate from an external service
    rates = {
      'vnd' => 1.0,
      'usd' => 23000.0,
      'eur' => 27000.0
    }
    rates[currency] || 1.0
  end
end
