# This file loads the appropriate seed file based on the current environment
# To add seed data, add data to the appropriate seed file:
# - db/seeds/development.rb
# - db/seeds/production.rb

load Rails.root.join("db", "seeds", "#{Rails.env.downcase}.rb")
