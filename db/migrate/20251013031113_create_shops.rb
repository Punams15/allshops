class CreateShops < ActiveRecord::Migration[8.0]
  def change
    create_table :shops, if_not_exists: true do |t|
      t.string :name
      t.text :description
      t.references :owner, null: false, foreign_key: true

      t.timestamps
    end
  end
end
