class AddMontoADecimalEnMovimientos < ActiveRecord::Migration[8.1]
  def change
    change_column :movimientos, :monto, :decimal, precision: 10, scale: 2
  end
end
