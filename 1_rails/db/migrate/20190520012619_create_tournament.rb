class CreateTournament < ActiveRecord::Migration[5.2]
  def change
    create_table :tournaments do |t|
      t.references :tournament_master, foreign_key: true, null: false
      t.text :sub_title, null: true
      t.integer :held_times, default: 0
      t.integer :division, default: 0
      t.integer :kind, default: 0
      t.text :schedule, null: false
      t.integer :rainy, default: 0
      t.datetime :application_start_date, null: false
      t.datetime :application_end_date, null: false
      t.timestamps
    end
  end
end
