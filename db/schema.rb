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

ActiveRecord::Schema[8.1].define(version: 2026_04_04_161410) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "explanation_requests", force: :cascade do |t|
    t.text "ai_explanation"
    t.datetime "created_at", null: false
    t.text "source_text"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_explanation_requests_on_user_id"
  end

  create_table "feedbacks", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.bigint "research_session_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["research_session_id"], name: "index_feedbacks_on_research_session_id"
    t.index ["user_id"], name: "index_feedbacks_on_user_id"
  end

  create_table "generated_reports", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "report_content"
    t.bigint "research_session_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["research_session_id"], name: "index_generated_reports_on_research_session_id"
    t.index ["user_id"], name: "index_generated_reports_on_user_id"
  end

  create_table "research_sessions", force: :cascade do |t|
    t.text "context"
    t.datetime "created_at", null: false
    t.string "experience_level"
    t.string "output_format"
    t.string "skill_level"
    t.string "tone"
    t.string "topic"
    t.string "understanding_level"
    t.datetime "updated_at", null: false
    t.text "user_goal"
    t.bigint "user_id", null: false
    t.string "user_type"
    t.index ["user_id"], name: "index_research_sessions_on_user_id"
  end

  create_table "research_steps", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.bigint "research_session_id", null: false
    t.string "step_name"
    t.datetime "updated_at", null: false
    t.index ["research_session_id"], name: "index_research_steps_on_research_session_id"
  end

  create_table "subscription_plans", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "identifier"
    t.string "name"
    t.integer "price_cents"
    t.datetime "updated_at", null: false
    t.index ["identifier"], name: "index_subscription_plans_on_identifier"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "status"
    t.bigint "subscription_plan_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["subscription_plan_id"], name: "index_subscriptions_on_subscription_plan_id"
    t.index ["user_id"], name: "index_subscriptions_on_user_id"
  end

  create_table "thinking_sessions", force: :cascade do |t|
    t.text "ai_response"
    t.datetime "created_at", null: false
    t.text "thinking_prompt"
    t.string "topic"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_thinking_sessions_on_user_id"
  end

  create_table "usage_logs", force: :cascade do |t|
    t.string "action"
    t.datetime "created_at", null: false
    t.jsonb "metadata"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_usage_logs_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "explanation_requests", "users"
  add_foreign_key "feedbacks", "research_sessions"
  add_foreign_key "feedbacks", "users"
  add_foreign_key "generated_reports", "research_sessions"
  add_foreign_key "generated_reports", "users"
  add_foreign_key "research_sessions", "users"
  add_foreign_key "research_steps", "research_sessions"
  add_foreign_key "subscriptions", "subscription_plans"
  add_foreign_key "subscriptions", "users"
  add_foreign_key "thinking_sessions", "users"
  add_foreign_key "usage_logs", "users"
end
