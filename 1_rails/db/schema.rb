# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 2019_10_07_064516) do

  create_table "active_storage_attachments", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.bigint "byte_size", null: false
    t.string "checksum", null: false
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "category_masters", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "item_masters", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", null: false
    t.integer "number", default: 1
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tournament_details", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "tournament_id", null: false
    t.bigint "item_master_id", null: false
    t.bigint "category_master_id"
    t.date "schedule", null: false
    t.time "schedule_start_time", null: false
    t.time "schedule_end_time", null: false
    t.integer "fee", default: 0
    t.integer "capacity", default: 0
    t.date "age_limit_upper"
    t.date "age_limit_lower"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_master_id"], name: "index_tournament_details_on_category_master_id"
    t.index ["item_master_id"], name: "index_tournament_details_on_item_master_id"
    t.index ["tournament_id"], name: "index_tournament_details_on_tournament_id"
  end

  create_table "tournament_masters", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", null: false
    t.integer "start_year", null: false
    t.text "image"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tournaments", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "tournament_master_id", null: false
    t.text "sub_title"
    t.integer "held_times", default: 0
    t.integer "division", default: 0
    t.integer "kind", default: 0
    t.text "schedule", null: false
    t.integer "rainy", default: 0
    t.datetime "application_start_date", null: false
    t.datetime "application_end_date", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "image"
    t.index ["tournament_master_id"], name: "index_tournaments_on_tournament_master_id"
  end

  create_table "users", options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.text "name", null: false
    t.text "name_kana", null: false
    t.date "birthday", null: false
    t.text "phone", null: false
    t.text "email", null: false
    t.text "belong"
    t.text "result"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "tournament_details", "category_masters"
  add_foreign_key "tournament_details", "item_masters"
  add_foreign_key "tournament_details", "tournaments"
  add_foreign_key "tournaments", "tournament_masters"
end
