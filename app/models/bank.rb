# frozen_string_literal: true

class Bank < ApplicationRecord
  has_many :bank_accounts, dependent: :destroy

  validates :name, presence: true, uniqueness: { case_sensitive: false }
end
