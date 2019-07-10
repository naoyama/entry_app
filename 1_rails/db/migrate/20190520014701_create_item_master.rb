class CreateItemMaster < ActiveRecord::Migration[5.2]
  def change
    create_table :item_masters do |t|
      t.string :name, null: false
      t.integer :number, default: 1
      t.timestamps
    end
  end
end
