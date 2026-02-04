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

ActiveRecord::Schema[8.1].define(version: 2026_01_26_162309) do
  create_table "accounts", force: :cascade do |t|
    t.string "account_type"
    t.string "bank_name"
    t.datetime "created_at", null: false
    t.boolean "is_active"
    t.string "nickname"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_accounts_on_user_id"
  end

  create_table "bill_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_bill_types_on_user_id"
  end

  create_table "bills", force: :cascade do |t|
    t.integer "account_id", null: false
    t.decimal "amount"
    t.integer "bill_type_id", null: false
    t.datetime "created_at", null: false
    t.integer "due_date_of_month"
    t.date "end_date"
    t.string "frequency"
    t.string "is_active"
    t.boolean "is_auto_debit"
    t.string "name"
    t.date "start_date"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["account_id"], name: "index_bills_on_account_id"
    t.index ["bill_type_id"], name: "index_bills_on_bill_type_id"
    t.index ["user_id"], name: "index_bills_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "accounts", "users"
  add_foreign_key "bill_types", "users"
  add_foreign_key "bills", "accounts"
  add_foreign_key "bills", "bill_types"
  add_foreign_key "bills", "users"
  add_foreign_key "sessions", "users"
end
