FactoryBot.define do
  factory :experience do
    user
    name { "MyString" }
    description { "MyText" }
    headline { "MyString" }
    address_1 { Faker::Address.street_address }
    city { Faker::Address.city }
    state { Faker::Address.state }
    country_code { Faker::Address.country_code }
    latitude { 1.5 }
    longitude { 1.5 }
  end
end
