class CreateSubscriptionPlans < ActiveRecord::Migration[8.1]
  def change
    create_table :subscription_plans do |t|
      t.string :name
      t.integer :price_cents
      t.string :identifier

      t.timestamps
    end
    add_index :subscription_plans, :identifier
  end
end
