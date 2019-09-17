class CreateUser < ActiveRecord::Migration[5.2]
  def change
    create_table :users do |t|
      t.text :name, null: false
      t.text :name_kana, null: false
      t.date :birthday, null: false
      t.text :phone, null: false
      t.text :email, null: false
      t.text :belong, null: true
      t.text :result, null: true

      t.timestamps
    end
  end
end
