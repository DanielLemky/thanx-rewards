# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_07_23_165221) do
  create_table "reward_redemptions", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "reward_id", null: false
    t.integer "points_spent", null: false
    t.datetime "redeemed_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["redeemed_at"], name: "index_reward_redemptions_on_redeemed_at"
    t.index ["reward_id"], name: "index_reward_redemptions_on_reward_id"
    t.index ["user_id", "redeemed_at"], name: "index_reward_redemptions_on_user_id_and_redeemed_at"
    t.index ["user_id"], name: "index_reward_redemptions_on_user_id"
    t.check_constraint "points_spent > 0", name: "points_spent_positive"
  end

  create_table "rewards", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.integer "points_cost", null: false
    t.boolean "available", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["available"], name: "index_rewards_on_available"
    t.index ["points_cost"], name: "index_rewards_on_points_cost"
    t.check_constraint "points_cost > 0", name: "points_cost_positive"
  end

  create_table "users", force: :cascade do |t|
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "points_balance", default: 0, null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.check_constraint "points_balance >= 0", name: "points_balance_non_negative"
  end

  add_foreign_key "reward_redemptions", "rewards"
  add_foreign_key "reward_redemptions", "users"
end
