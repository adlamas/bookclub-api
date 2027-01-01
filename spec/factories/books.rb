FactoryBot.define do
  factory :book do
    title { Faker::Book.title }
    slug { Faker::Internet.unique.slug }
    subtitle { Faker::Book.genre }
    description { Faker::Lorem.paragraph }
    format { :ebook }
    status { :draft }
    language { "en" }
    published_on { Faker::Date.backward(days: 365) }
    isbn { Faker::Code.unique.isbn }
    duration_seconds { nil }
    average_rating { 0.0 }
    reviews_count { 0 }
    metadata { {} }

    trait :audiobook do
      format { :audiobook }
      duration_seconds { 3600 }
    end

    trait :published do
      status { :published }
    end
  end
end
