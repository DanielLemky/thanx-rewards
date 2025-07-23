class AddPointsBalanceToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :points_balance, :integer, default: 0, null: false
    add_check_constraint :users, "points_balance >= 0", name: "points_balance_non_negative"
  end
end
