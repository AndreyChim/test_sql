ActiveRecord::Schema[8.0].define(version: 2025_06_01_003734) do
  create_table "authors", force: :cascade do |t|
    t.string "name", limit: 255
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
  end

  create_table "books", force: :cascade do |t|
    t.string "title"
    t.boolean "published"
    t.integer "author_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_books_on_author_id"
  end

  add_foreign_key "books", "authors"
end
