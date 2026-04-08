# frozen_string_literal: true

FactoryBot.define do
  factory :bank_account do
    association :bank
    account_number { Faker::Number.unique.number(digits: 10).to_s }
    account_holder { Faker::Name.name }

    trait :with_balance do
      balance { Faker::Number.decimal(l_digits: 4, r_digits: 2) }
    end
  end
end
