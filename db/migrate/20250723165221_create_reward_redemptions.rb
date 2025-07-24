class CreateRewardRedemptions < ActiveRecord::Migration[8.0]
  def change
    create_table :reward_redemptions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :reward, null: false, foreign_key: true
      t.integer :points_spent, null: false
      t.datetime :redeemed_at, null: false

      t.timestamps
    end

    add_index :reward_redemptions, [ :user_id, :redeemed_at ]
    add_index :reward_redemptions, :redeemed_at
    add_check_constraint :reward_redemptions, "points_spent > 0", name: "points_spent_positive"
  end
end
