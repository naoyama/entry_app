class AddcolumTournament < ActiveRecord::Migration[5.2]
  def change
    add_column :tournaments, :image, :text
  end
end
