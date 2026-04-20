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

ActiveRecord::Schema[8.1].define(version: 2026_03_31_113419) do
  create_table "plantings", force: :cascade do |t|
    t.integer "actual_location"
    t.datetime "created_at", null: false
    t.date "inside_planting_date"
    t.text "notes"
    t.integer "seed_id", null: false
    t.datetime "updated_at", null: false
    t.date "when_was_planted_outside"
    t.integer "year"
    t.index ["seed_id"], name: "index_plantings_on_seed_id"
  end

  create_table "seeds", force: :cascade do |t|
    t.string "brand"
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "quantity_available"
    t.integer "recommended_location"
    t.text "seed_notes"
    t.integer "start_method"
    t.datetime "updated_at", null: false
    t.integer "when_to_plant_inside"
    t.integer "when_to_plant_outside"
  end

  add_foreign_key "plantings", "seeds"
end
