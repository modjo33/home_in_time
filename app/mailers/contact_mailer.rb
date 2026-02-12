class ContactMailer < ApplicationMailer
  def nouveau_message(contact_message)
    @contact_message = contact_message
    mail(
      to: ENV.fetch("CONTACT_EMAIL", "contact@home-in-time.fr"),
      subject: "Nouveau message de contact — #{@contact_message.sujet.presence || 'Sans objet'}"
    )
  end
end
