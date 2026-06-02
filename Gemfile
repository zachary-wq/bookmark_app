source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.1.3"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft"
# Use postgresql as the database for Active Record
gem "pg", "~> 1.1"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"
# Bundle and transpile JavaScript [https://github.com/rails/jsbundling-rails]
# gem "jsbundling-rails"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"
# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"
# Bundle and process CSS [https://github.com/rails/cssbundling-rails]
# gem "cssbundling-rails"
# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder"


# Use Kredis to get higher-level data types in Redis [https://github.com/rails/kredis]
# gem "kredis"


# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Use the database-backed adapters for Rails.cache, Active Job, and Action Cable
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem "kamal", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
gem "image_processing", "~> 1.2"

# Background Jobs
# gem "good_job"

# Simple, but flexible HTTP client library, with support for multiple backends.
gem "faraday"
gem "faraday-retry"

# Styling a SVG document with CSS for use on the web is most reliably achieved by adding classes to the document and embedding it inline in the HTML.
gem "inline_svg"

# Ruby toolkit for the GitHub API.
gem "octokit"

#  The Best Pagination Ruby Gem
# gem "kaminari"
gem "pagy"

# Global settings for your Rails application.
gem "rails-settings-cached"

# CSV Reading and Writing
# gem "csv"

# The safe Markdown parser, reloaded.
# gem "redcarpet"

# FriendlyId is the “Swiss Army bulldozer” of slugging and permalink plugins for ActiveRecord.
gem "friendly_id"

# Turbo-charged counter caches for your Rails app.
gem "counter_culture"

# A Ruby gem to load environment variables from `.env`.
gem "dotenv-rails"

# Authorization
# gem "pundit"

# PublicSuffix is a Ruby domain name parser
gem "public_suffix"

# Track changes to your rails models
gem "paper_trail", "~> 17.0"

# Rubyzip is a ruby library for reading and writing zip files.
gem "rubyzip"

# A Ruby Library for dealing with money and currency conversion.
gem "money"

gem "vite_rails"

# Local Time makes it easy to display times and dates to users in their local time. 
gem "local_time"

gem "recaptcha"

gem 'rails-i18n', '~> 8.1.0' # For Rails >= 8.1.0

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # Audits gems for known security defects (use config/bundler-audit.yml to ignore issues)
  gem "bundler-audit", require: false

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", require: false

  # Active Record Doctor helps to keep the database in a good shape.
  gem 'active_record_doctor'
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"

  # Manage translation and localization with static analysis, for Ruby i18n
  gem "i18n-tasks"

  gem "erb_lint"

  gem "hotwire-livereload"

  # Preview mail in the browser instead of sending.
  gem "letter_opener"

  gem "ruby-lsp-rails"
  # A library for generating fake data such as names, addresses, and phone numbers.
  gem "faker"

  gem "foreman", require: false

  # A series of things you can use to benchmark a Rails or Ruby app.
  gem "derailed_benchmarks"

  # Add a comment summarizing the current schema to the top or bottom of each of your models.
  # gem "annotate", git: "https://github.com/ctran/annotate_models.git"
  # https://github.com/drwl/annotaterb
  gem "annotaterb"

  # Brakeman is a static analysis tool which checks Ruby on Rails applications for security vulnerabilities.
  gem 'brakeman', require: false

  # rails_best_practices is a code metric tool to check the quality of Rails code.
  gem 'rails_best_practices', require: false
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem "capybara"
  gem "selenium-webdriver"

  gem "mocha"
  gem "vcr"
  gem "webmock"
  gem "climate_control"
  gem "simplecov", require: false
end
