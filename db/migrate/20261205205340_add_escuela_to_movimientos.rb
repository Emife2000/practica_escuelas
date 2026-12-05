class AddEscuelaToMovimientos < ActiveRecord::Migration[8.1]
  def change
    add_reference :movimientos, :escuela, null: false, foreign_key: true
  end
end
