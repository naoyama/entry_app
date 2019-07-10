class CreateCategory < ActiveRecord::Migration[5.2]
  def change
    create_table :category_masters do |t|
      t.string :name, null: false
      t.timestamps
    end
  end
end
