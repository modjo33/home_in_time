class ContactController < ApplicationController
  def new
    @contact_message = ContactMessage.new
  end

  def create
    @contact_message = ContactMessage.new(contact_message_params)

    if @contact_message.save
      ContactMailer.nouveau_message(@contact_message).deliver_later
      redirect_to contact_path, flash: { success: "Merci pour votre message ! Nous vous répondons dans les plus brefs délais." }
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def contact_message_params
    params.require(:contact_message).permit(:nom, :email, :telephone, :sujet, :message)
  end
end
