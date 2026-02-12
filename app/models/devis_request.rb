class DevisRequest < ApplicationRecord
  TYPES = %w[syndic gestion_locative transaction].freeze

  QUALITES = [
    "Copropriétaire",
    "Membre du Conseil Syndical",
    "Président du Conseil Syndical",
    "Autre(s)"
  ].freeze

  MOTIFS = [
    "Je souhaite changer de syndic dès que possible",
    "Je réfléchis à un éventuel changement de syndic",
    "Je me renseigne simplement sur les tarifs/prestations",
    "Autre(s)"
  ].freeze

  TYPES_BIEN_GESTION = %w[Appartement Maison Local\ commercial Autre].freeze
  TYPES_BIEN_TRANSACTION = %w[Appartement Maison Local\ commercial Terrain Autre].freeze

  validates :nom, presence: true
  validates :prenom, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :telephone, presence: true
  validates :type_devis, inclusion: { in: TYPES }
  validates :adresse_copropriete, presence: true
  validates :nombre_lots, presence: true, if: -> { type_devis == "syndic" }
end
