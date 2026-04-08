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

ActiveRecord::Schema[8.1].define(version: 2025_12_12_094408) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pgcrypto"

  create_table "allowlist_jwts", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "exp", null: false
    t.string "token", null: false
    t.integer "token_type", default: 0, null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["token"], name: "index_allowlist_jwts_on_token", unique: true
  end

  create_table "bank_account_logs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.decimal "amount", default: "0.0", null: false
    t.uuid "bank_account_id", null: false
    t.datetime "created_at", null: false
    t.decimal "new_balance", default: "0.0", null: false
    t.decimal "old_balance", default: "0.0", null: false
    t.string "source_action", limit: 50
    t.uuid "source_object_id"
    t.datetime "updated_at", null: false
    t.index ["bank_account_id"], name: "index_bank_account_logs_on_bank_account_id"
  end

  create_table "bank_accounts", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "account_holder", limit: 100, null: false
    t.string "account_number", limit: 20, null: false
    t.decimal "balance", precision: 20, scale: 6, default: "0.0", null: false
    t.uuid "bank_id", null: false
    t.integer "card_type", default: 1
    t.datetime "created_at", null: false
    t.date "expired_date"
    t.decimal "locked_balance", precision: 20, scale: 6, default: "0.0", null: false
    t.jsonb "locked_balance_details", default: {}
    t.integer "status", default: 1
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["account_number", "bank_id"], name: "index_bank_accounts_on_account_number_and_bank_id", unique: true
    t.index ["bank_id", "user_id"], name: "index_bank_accounts_on_bank_id_and_user_id", unique: true
    t.index ["bank_id"], name: "index_bank_accounts_on_bank_id"
  end

  create_table "banks", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "bin", limit: 20
    t.string "code", limit: 30, null: false
    t.datetime "created_at", null: false
    t.boolean "is_active", default: true
    t.string "name", limit: 255, null: false
    t.string "short_name", limit: 100, null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_banks_on_code", unique: true
    t.index ["short_name"], name: "index_banks_on_short_name", unique: true
  end

  create_table "configs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_secret", default: false
    t.string "name", limit: 200
    t.string "type", limit: 100
    t.datetime "updated_at", null: false
    t.string "value", limit: 500
    t.integer "value_type", default: 0, null: false
  end

  create_table "transactions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.decimal "amount", default: "0.0", null: false
    t.uuid "bank_account_id", null: false
    t.datetime "created_at", null: false
    t.integer "currency", default: 1
    t.float "currency_rate"
    t.text "description"
    t.jsonb "metadata", default: {}
    t.datetime "occurred_at"
    t.decimal "receive_amount", precision: 20, scale: 6
    t.integer "s_type", default: 1
    t.integer "status", default: 1
    t.string "transaction_code", limit: 30
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["bank_account_id"], name: "index_transactions_on_bank_account_id"
  end

  add_foreign_key "bank_account_logs", "bank_accounts"
  add_foreign_key "bank_accounts", "banks"
  add_foreign_key "transactions", "bank_accounts"
end
