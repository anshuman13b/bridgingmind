# app/controllers/contacts_controller.rb
class ContactsController < ApplicationController
  layout "homepage"
  def contacts
    @ngo_contact = {
      address: "Chakashraf, Nirpur, Samastipur, Bihar, 842002",
      phone: "+91 8285331654",
      email: "hello@bridgingmind.org"
    }
  end

  def submit_contact
    # Debug: Check current mailer configuration
    Rails.logger.info "=" * 80
    Rails.logger.info "MAILER DEBUG - BEFORE SENDING:"
    Rails.logger.info "ApplicationMailer.delivery_method: #{ApplicationMailer.delivery_method}"
    Rails.logger.info "ApplicationMailer.smtp_settings: #{ApplicationMailer.smtp_settings}"
    Rails.logger.info "=" * 80
    # Validate required fields
    if params[:name].blank? || params[:email].blank? || params[:message].blank?
      flash[:error] = "Please fill in all required fields."
      redirect_to contacts_path and return
    end

    # Validate email format
    unless params[:email] =~ /\A[^@\s]+@[^@\s]+\z/
      flash[:error] = "Please enter a valid email address."
      redirect_to contacts_path and return
    end

    contact_params = {
      name: params[:name].strip,
      email: params[:email].strip,
      phone: params[:phone]&.strip,
      subject: params[:subject].presence || "General Inquiry",
      message: params[:message].strip
    }

    begin
      # Send emails
      ContactMailer.contact_notification(contact_params).deliver_now
      ContactMailer.thank_you_email(contact_params).deliver_now

      flash[:success] = "Thank you for your message! We have sent you a confirmation email and will get back to you soon."
    rescue Net::SMTPAuthenticationError, Net::SMTPServerBusy => e
      flash[:error] = "Sorry, there was an error sending your message. Please try again later."
      Rails.logger.error "Email delivery error: #{e.message}"
    rescue => e
      flash[:error] = "Sorry, there was an unexpected error. Please try again later."
      Rails.logger.error "Contact form error: #{e.message}"
    end

    redirect_to contacts_path
  end
end