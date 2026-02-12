class AddFieldsToDevisRequests < ActiveRecord::Migration[8.1]
  def change
    add_column :devis_requests, :prenom, :string
    add_column :devis_requests, :qualite, :string
    add_column :devis_requests, :date_ag, :date
    add_column :devis_requests, :motif_devis, :string
    add_column :devis_requests, :type_bien, :string
    add_column :devis_requests, :surface, :string
    add_column :devis_requests, :loyer_estime, :string
    add_column :devis_requests, :nombre_pieces, :string
    add_column :devis_requests, :etage, :string
    add_column :devis_requests, :prix_souhaite, :string
  end
end
