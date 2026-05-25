source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.2"

gem "rails", "~> 7.0.0"
gem "pg", "~> 1.1"
gem "puma", "~> 5.0"
gem "bcrypt", "~> 3.1.7"
gem "jwt"
gem "rack-cors"
gem "tzinfo-data", platforms: %i[ mswin mingw x64_mingw ]

group :development, :test do
  gem "debug", platforms: %i[ mri mswin mingw x64_mingw ]
end

group :development do
  gem "bootsnap", require: false
end
