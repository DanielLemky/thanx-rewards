class CreateRewards < ActiveRecord::Migration[8.0]
  def change
    create_table :rewards do |t|
      t.string :name, null: false
      t.text :description
      t.integer :points_cost, null: false
      t.boolean :available, default: true, null: false

      t.timestamps
    end

    add_index :rewards, :available
    add_index :rewards, :points_cost
    add_check_constraint :rewards, "points_cost > 0", name: "points_cost_positive"
  end
end
