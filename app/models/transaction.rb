# frozen_string_literal: true

class Transaction < ApplicationRecord
  belongs_to :bank_account

  enum :s_type, {
    deposit: 1,
    withdraw: 2
  }, validate: true

  enum :status, {
    pending: 1,
    success: 2,
    failed: 3,
    canceled: 4
  }, validate: true

  enum :currency, { vnd: 1, usd: 2 }, suffix: true, validate: true

  validates :amount, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 10_000_000_000 }
  validates :user_id, presence: true

  scope :search_by, ->(query) {
    where('transaction_code ILIKE :q OR description ILIKE :q', q: "%#{query}%")
  }
end
