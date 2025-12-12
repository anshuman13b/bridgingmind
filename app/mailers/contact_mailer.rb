# app/mailers/contact_mailer.rb
class ContactMailer < ApplicationMailer
  # default from: "noreply@yourngo.org"
  # self.smtp_setting = {
  # address: 'smtp.gmail.com',
  #   port: 587,
  #   domain: 'yourdomain.com',
  #   user_name: ENV['SMTP_USERNAME'],
  #   password: ENV['SMTP_PASSWORD'],
  #   authentication: 'plain',
  #   enable_starttls_auto: true
  # }

  def contact_notification(contact_params)
    @name = contact_params[:name]
    @email = contact_params[:email]
    @phone = contact_params[:phone]
    @subject = contact_params[:subject]
    @message = contact_params[:message]

    mail(
      to: "hello@bridgingmind.org", # Replace with your care email
      subject: "New Contact Form Submission: #{@subject}"
    )
  end

  def thank_you_email(contact_params)
    @name = contact_params[:name]
    @email = contact_params[:email]

    mail(
      to: @email,
      subject: "Thank you for contacting us!"
    )
  end
end