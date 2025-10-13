class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders, if_not_exists: true do |t|
      t.references :shop, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :status

      t.timestamps
    end
  end
end

