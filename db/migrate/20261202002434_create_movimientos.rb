class CreateMovimientos < ActiveRecord::Migration[8.1]
  def change
    create_table :movimientos do |t|
      t.string :tipo
      t.string :concepto
      t.integer :monto
      t.date :fecha

      t.timestamps
    end
  end
end
