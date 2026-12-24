FactoryBot.define do
  factory :feature do
    name { "new_integration" }
    active { false }

    trait :active do
      active { true }
    end
  end
end
