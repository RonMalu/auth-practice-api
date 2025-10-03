# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

# Clear existing data (optional, prevents duplicates on reseed)
Product.destroy_all
User.destroy_all

# Create some users
user1 = User.create!(
  name: "Alice",
  email: "alice@example.com",
  password: "password123",   # will be hashed by has_secure_password
  role: "admin"
)

user2 = User.create!(
  name: "Bob",
  email: "bob@example.com",
  password: "password123",
  role: "customer"
)

# Create products for each user
Product.create!(name: "Laptop", price: 1200, user: user1)
Product.create!(name: "Phone", price: 800, user: user1)

Product.create!(name: "Tablet", price: 500, user: user2)
Product.create!(name: "Headphones", price: 150, user: user2)

puts "Seeded #{User.count} users and #{Product.count} products."
