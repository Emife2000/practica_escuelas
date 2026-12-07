class CreateMaestros < ActiveRecord::Migration[8.1]
  def change
    create_table :maestros do |t|
      t.string :nombre
      t.string :materia
      t.references :escuela, null: false, foreign_key: true

      t.timestamps
    end
  end
end
