class AddPartidaToMovimientos < ActiveRecord::Migration[8.1]
  def change
    add_column :movimientos, :partida, :integer
  end
end
