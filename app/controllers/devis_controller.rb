class DevisController < ApplicationController
  def syndic
    @devis_request = DevisRequest.new(type_devis: "syndic")
  end

  def gestion_locative
    @devis_request = DevisRequest.new(type_devis: "gestion_locative")
  end

  def transaction
    @devis_request = DevisRequest.new(type_devis: "transaction")
  end

  def create
    @devis_request = DevisRequest.new(devis_request_params)

    if @devis_request.save
      DevisMailer.nouvelle_demande(@devis_request).deliver_later
      redirect_to devis_confirmation_path
    else
      render action_for_type, status: :unprocessable_entity
    end
  end

  def confirmation
  end

  private

  def devis_request_params
    params.require(:devis_request).permit(
      :nom, :prenom, :email, :telephone, :adresse_copropriete,
      :nombre_lots, :message, :type_devis,
      :qualite, :date_ag, :motif_devis,
      :type_bien, :surface, :loyer_estime,
      :nombre_pieces, :etage, :prix_souhaite
    )
  end

  def action_for_type
    case @devis_request.type_devis
    when "gestion_locative" then :gestion_locative
    when "transaction" then :transaction
    else :syndic
    end
  end
end
