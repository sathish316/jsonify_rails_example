source "https://rubygems.org"

ruby ">= 3.3"

gem "rails", "~> 8.1.4"

# Use sqlite3 as the database for Active Record
gem "sqlite3", ">= 2.1"

# The modern asset pipeline for Rails
gem "propshaft"

# Bundle and transpile TypeScript with esbuild (see package.json)
gem "jsbundling-rails"

# Use the Puma web server
gem "puma", ">= 7.0"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

gem "scrapify"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
end
