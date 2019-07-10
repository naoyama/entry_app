class CreateTournamentMaster < ActiveRecord::Migration[5.2]
  def change
    create_table :tournament_masters do |t|
      t.string :name, null: false
      t.integer :start_year, null: false
      t.text :image, null: true
      t.timestamps
    end
  end
end
