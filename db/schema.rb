# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_11_184617) do
  create_table "escuelas", force: :cascade do |t|
    t.string "cct"
    t.string "nombre"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "maestros", force: :cascade do |t|
    t.string "nombre"
    t.string "materia"
    t.integer "escuela_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["escuela_id"], name: "index_maestros_on_escuela_id"
  end

  create_table "movimientos", force: :cascade do |t|
    t.string "tipo"
    t.string "concepto"
    t.decimal "monto", precision: 10, scale: 2
    t.date "fecha"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "escuela_id", null: false
    t.integer "partida"
    t.index ["escuela_id"], name: "index_movimientos_on_escuela_id"
  end

  add_foreign_key "maestros", "escuelas"
  add_foreign_key "movimientos", "escuelas"
end
