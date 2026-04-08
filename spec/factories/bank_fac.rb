# frozen_string_literal: true

#
FactoryBot.define do
  factory :bank do
    sequence(:name) { |n| "Bank #{n}" }
    sequence(:short_name) { |n| "Short name #{n}" }
    sequence(:code) { |n| "code: #{n}" }
    bin { Faker::Number.unique.number(digits: 10).to_s }
  end
end
