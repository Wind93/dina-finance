# frozen_string_literal: true

class BankAccount < ApplicationRecord
  include BalanceMethods
  belongs_to :bank

  enum :status, { active: 1, inactive: 2 }, validate: true
  enum :card_type, { credit: 1, debit: 2, prepaid: 3, atm: 4 }, validate: true

  validates :account_number, presence: true, uniqueness: { scope: :bank_id }
  validates :account_holder, presence: true, length: { maximum: 100 }
  validates :account_number, length: { minimum: 5, maximum: 20 }
  validates :bank_id, uniqueness: { scope: :user_id }

  validate :expired_date_must_be_valid_and_in_future

  scope :search_by, ->(query) {
    where("account_number ILIKE :q OR account_holder ILIKE :q", q: "%#{query}%")
  }

  private

  def expired_date_must_be_valid_and_in_future
    return if expired_date.blank?

    unless expired_date.is_a?(Date)
      errors.add(:expired_date, "must be a valid date")
      return
    end

    if expired_date < Date.today
      errors.add(:expired_date, "must be in the future")
    end
  end
end
