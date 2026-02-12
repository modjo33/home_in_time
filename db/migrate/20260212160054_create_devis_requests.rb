class CreateDevisRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :devis_requests do |t|
      t.string :nom
      t.string :email
      t.string :telephone
      t.string :adresse_copropriete
      t.integer :nombre_lots
      t.text :message
      t.string :type_devis

      t.timestamps
    end
  end
end
