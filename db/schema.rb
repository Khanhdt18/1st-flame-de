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

ActiveRecord::Schema[7.0].define(version: 202311473225243) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "categories", force: :cascade do |t|
    t.string "category_1", null: false
    t.string "category_2"
    t.string "category_3"
    t.bigint "experience_id", null: false
    t.index ["experience_id"], name: "index_categories_on_experience_id"
  end

  create_table "conversations", force: :cascade do |t|
    t.string "service_user"
    t.string "service_provider"
    t.bigint "experience_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "read"
    t.string "last_receiver"
    t.index ["experience_id"], name: "index_conversations_on_experience_id"
  end

  create_table "delivery_details", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "delivery_first_name"
    t.string "delivery_last_name"
    t.string "delivery_address_1"
    t.string "delivery_address_2"
    t.string "delivery_city"
    t.string "delivery_zip_code"
    t.string "delivery_phone_number"
    t.string "delivery_country_code"
    t.index ["user_id"], name: "index_delivery_details_on_user_id"
  end

  create_table "experiences", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "headline"
    t.string "city"
    t.string "state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "address_1"
    t.string "address_2"
    t.integer "price_cents"
    t.string "price_currency"
    t.float "latitude"
    t.float "longitude"
    t.string "zip_code"
    t.integer "reviews_count", default: 0, null: false
    t.decimal "average_rating", default: "0.0", null: false
    t.string "country_code"
    t.bigint "user_id", null: false
    t.integer "delivery_fee_cents"
    t.string "delivery_fee_currency"
    t.integer "service_fee_cents"
    t.string "service_fee_currency"
    t.string "status"
    t.index ["user_id"], name: "index_experiences_on_user_id"
  end

  create_table "favorites", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "experience_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["experience_id", "user_id"], name: "index_favorites_on_experience_id_and_user_id", unique: true
    t.index ["experience_id"], name: "index_favorites_on_experience_id"
    t.index ["user_id"], name: "index_favorites_on_user_id"
  end

  create_table "messages", force: :cascade do |t|
    t.string "creator"
    t.string "content"
    t.bigint "conversation_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "read"
    t.index ["conversation_id"], name: "index_messages_on_conversation_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.string "content"
    t.string "notification_type"
    t.boolean "read"
    t.string "receiver"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "link"
  end

  create_table "payments", force: :cascade do |t|
    t.bigint "reservation_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "subtotal_cents"
    t.string "subtotal_currency"
    t.integer "delivery_fee_cents"
    t.string "delivery_fee_currency"
    t.integer "service_fee_cents"
    t.string "service_fee_currency"
    t.integer "total_cents"
    t.string "total_currency"
    t.string "stripe_charge_id"
    t.integer "quantity"
    t.string "stripe_card_id"
    t.string "stripe_customer_id"
    t.index ["reservation_id"], name: "index_payments_on_reservation_id"
  end

  create_table "profiles", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "address_1"
    t.string "address_2"
    t.string "city"
    t.string "state"
    t.float "latitude"
    t.float "longitude"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "zip_code"
    t.string "first_name"
    t.string "last_name"
    t.string "country_code"
    t.string "phone_number"
    t.string "language_1"
    t.string "language_2"
    t.string "language_3"
    t.text "intro"
    t.index ["user_id"], name: "index_profiles_on_user_id"
  end

  create_table "reservations", force: :cascade do |t|
    t.bigint "experience_id", null: false
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.date "delivery_date"
    t.string "delivery_state"
    t.string "delivery_first_name"
    t.string "delivery_last_name"
    t.string "delivery_address_1"
    t.string "delivery_address_2"
    t.string "delivery_city"
    t.string "delivery_zip_code"
    t.string "delivery_phone_number"
    t.string "delivery_country_code"
    t.string "delivery_time"
    t.string "status"
    t.index ["experience_id"], name: "index_reservations_on_experience_id"
    t.index ["user_id"], name: "index_reservations_on_user_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.text "title"
    t.text "body"
    t.integer "rating"
    t.bigint "reviewable_id"
    t.string "reviewable_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["reviewable_id", "reviewable_type"], name: "index_reviews_on_reviewable_id_and_reviewable_type"
    t.index ["user_id"], name: "index_reviews_on_user_id"
  end

  create_table "unavailable_dates", force: :cascade do |t|
    t.date "unavailable_date"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_unavailable_dates_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string "unconfirmed_email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "stripe_id"
    t.string "role"
    t.integer "terms_of_service"
    t.index ["confirmation_token"], name: "index_users_on_confirmation_token", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "categories", "experiences"
  add_foreign_key "conversations", "experiences"
  add_foreign_key "delivery_details", "users"
  add_foreign_key "experiences", "users"
  add_foreign_key "favorites", "experiences"
  add_foreign_key "favorites", "users"
  add_foreign_key "messages", "conversations"
  add_foreign_key "payments", "reservations"
  add_foreign_key "profiles", "users"
  add_foreign_key "reservations", "experiences"
  add_foreign_key "reservations", "users"
  add_foreign_key "reviews", "users"
  add_foreign_key "unavailable_dates", "users"
end
