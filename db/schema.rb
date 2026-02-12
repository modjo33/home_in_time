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

ActiveRecord::Schema[8.1].define(version: 2026_02_12_170301) do
  create_table "contact_messages", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.text "message"
    t.string "nom"
    t.string "sujet"
    t.string "telephone"
    t.datetime "updated_at", null: false
  end

  create_table "devis_requests", force: :cascade do |t|
    t.string "adresse_copropriete"
    t.datetime "created_at", null: false
    t.date "date_ag"
    t.string "email"
    t.string "etage"
    t.string "loyer_estime"
    t.text "message"
    t.string "motif_devis"
    t.string "nom"
    t.integer "nombre_lots"
    t.string "nombre_pieces"
    t.string "prenom"
    t.string "prix_souhaite"
    t.string "qualite"
    t.string "surface"
    t.string "telephone"
    t.string "type_bien"
    t.string "type_devis"
    t.datetime "updated_at", null: false
  end
end
