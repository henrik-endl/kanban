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

ActiveRecord::Schema[8.1].define(version: 2026_12_05_110260) do
  create_table "kanban_boards", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "kanban_cards", force: :cascade do |t|
    t.integer "column_id", null: false
    t.string "title", null: false
    t.text "description"
    t.integer "position", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index [ "column_id", "position" ], name: "index_kanban_cards_on_column_id_and_position", unique: true
    t.index [ "column_id" ], name: "index_kanban_cards_on_column_id"
  end

  create_table "kanban_columns", force: :cascade do |t|
    t.integer "board_id", null: false
    t.string "name", null: false
    t.integer "position", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index [ "board_id", "position" ], name: "index_kanban_columns_on_board_id_and_position", unique: true
    t.index [ "board_id" ], name: "index_kanban_columns_on_board_id"
  end

  create_table "kanban_comments", force: :cascade do |t|
    t.integer "card_id", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index [ "card_id" ], name: "index_kanban_comments_on_card_id"
  end

  add_foreign_key "kanban_cards", "kanban_columns", column: "column_id"
  add_foreign_key "kanban_columns", "kanban_boards", column: "board_id"
  add_foreign_key "kanban_comments", "kanban_cards", column: "card_id"
end
