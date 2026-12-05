class CreateEscuelas < ActiveRecord::Migration[8.1]
  def change
    create_table :escuelas do |t|
      t.string :cct
      t.string :nombre

      t.timestamps
    end
  end
end
