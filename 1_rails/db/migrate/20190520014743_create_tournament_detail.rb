class CreateTournamentDetail < ActiveRecord::Migration[5.2]
  def change
    create_table :tournament_details do |t|
      t.references :tournament, foreign_key: true, null: false
      t.references :item_master, foreign_key: true, null: false
      t.references :category_master, foreign_key: true, null: true
      t.date :schedule, null: false
      t.time :schedule_start_time, null: false
      t.time :schedule_end_time, null: false
      t.integer :fee, default: 0
      t.integer :capacity, default: 0
      t.date :age_limit_upper, null: true
      t.date :age_limit_lower, null: true

      t.timestamps
    end
  end
end
