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

ActiveRecord::Schema[7.2].define(version: 2026_05_28_125702) do
  create_table "escape_games", force: :cascade do |t|
    t.string "title"
    t.text "desc"
    t.text "question1"
    t.text "ans1"
    t.text "question2"
    t.text "ans2"
    t.text "question3"
    t.text "ans3"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "user_answers", force: :cascade do |t|
    t.string "user_ans1"
    t.string "user_ans2"
    t.string "user_ans3"
    t.integer "escape_game_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["escape_game_id"], name: "index_user_answers_on_escape_game_id"
  end

  add_foreign_key "user_answers", "escape_games"
end
