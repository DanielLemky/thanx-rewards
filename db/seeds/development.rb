return unless Rails.env.development?

# Sample Users
users = [
  {
    first_name: "John",
    last_name: "Smith",
    email_address: "john@example.com",
    password: "password123",
    points_balance: 1000
  },
  {
    first_name: "Jane",
    last_name: "Smith",
    email_address: "jane@example.com",
    password: "password123",
    points_balance: 500
  },
  {
    first_name: "Bob",
    last_name: "Johnson",
    email_address: "bob@example.com",
    password: "password123",
    points_balance: 250
  }
]

users.each do |user_attrs|
  User.find_or_create_by!(email_address: user_attrs[:email_address]) do |user|
    user.first_name = user_attrs[:first_name]
    user.last_name = user_attrs[:last_name]
    user.password = user_attrs[:password]
    user.points_balance = user_attrs[:points_balance]
  end
end

# Sample Rewards
rewards = [
  {
    name: "$5 Gift Cards",
    description: "A $5 gift card",
    points_cost: 100,
    available: true
  },
  {
    name: "$10 Gift Cards",
    description: "A $10 gift card",
    points_cost: 200,
    available: true
  },
  {
    name: "$20 Gift Cards",
    description: "A $20 gift card",
    points_cost: 400,
    available: true
  },
  {
    name: "$50 Gift Cards",
    description: "A $50 gift card",
    points_cost: 1000,
    available: true
  },
  {
    name: "Free Appetizer",
    description: "Your choice of an appetizer",
    points_cost: 200,
    available: true
  },
  {
    name: "Free Dessert",
    description: "Your choice of a dessert",
    points_cost: 200,
    available: true
  },
  {
    name: "Party Platter",
    description: "A party platter for your group to share",
    points_cost: 1000,
    available: true
  },
  {
    name: "An example unavailable reward",
    description: "This reward is to demonstrate an unavailable reward",
    points_cost: 1000,
    available: false
  }
]

rewards.each do |reward_attrs|
  Reward.find_or_create_by!(name: reward_attrs[:name]) do |reward|
    reward.description = reward_attrs[:description]
    reward.points_cost = reward_attrs[:points_cost]
    reward.available = reward_attrs[:available]
  end
end

puts "Created #{User.count} users and #{Reward.count} rewards"
