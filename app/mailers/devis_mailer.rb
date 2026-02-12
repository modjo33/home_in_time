class DevisMailer < ApplicationMailer
  def nouvelle_demande(devis_request)
    @devis_request = devis_request
    mail(
      to: ENV.fetch("CONTACT_EMAIL", "contact@home-in-time.fr"),
      subject: "Nouvelle demande de devis — #{type_label(@devis_request.type_devis)}"
    )
  end

  private

  def type_label(type)
    case type
    when "syndic" then "Syndic de copropriété"
    when "gestion_locative" then "Gestion locative"
    when "transaction" then "Transaction immobilière"
    else type
    end
  end
end
