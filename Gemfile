source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "~>3.2.0"

gem "country_select", "~> 6.0"

gem "rails", "~> 7.0.3"

gem "sprockets-rails"

gem "pg", "~> 1.1"

gem 'puma', "~> 6.0"

gem "importmap-rails"

gem "money-rails", "~>1.12"

gem "jsonapi-serializer"

gem "turbo-rails", "~>1.3.3"

gem "pundit"

gem "geocoder"

gem "stimulus-rails"

gem "tailwindcss-rails"

gem "jbuilder"

gem "redis", "~> 4.0"

gem "devise"


gem "stripe-rails"

gem 'sassc-rails'

gem "tzinfo-data", platforms: %i[ mingw mswin x64_mingw jruby ]

gem "bootsnap", require: false

gem "image_processing", "~> 1.2"

gem "aws-sdk-s3", require: false


group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri mingw x64_mingw ]
  gem "dotenv-rails"
  gem "factory_bot_rails"
  gem "faker", git: "https://github.com/faker-ruby/faker.git", :branch => "main"
  gem "pry-rails"
  gem "rspec-rails", "~> 5.1", ">= 5.1.2"
end

group :development do
  gem 'capistrano', require: false
  gem 'capistrano-rvm', require: false
  gem 'capistrano-rails', require: false
  gem 'capistrano-bundler', require: false
  gem 'capistrano3-puma',   require: false
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"

  # Add speed badges [https://github.com/MiniProfiler/rack-mini-profiler]
  # gem "rack-mini-profiler"

  # Speed up commands on slow machines / big apps [https://github.com/rails/spring]
  # gem "spring"
end


group :test do
  gem "shoulda-matchers", "~> 5.0"
end
