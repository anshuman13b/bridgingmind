# # app/mailers/application_mailer.rb
# class ApplicationMailer < ActionMailer::Base
#   default from: "noreply@yourngo.org"
#
#   # SMTP configuration for all mailers
#   self.delivery_method = :smtp
#   self.smtp_settings = {
#     address: 'smtp.gmail.com',
#     port: 587,
#     domain: 'yourngo.org',
#     user_name: ENV['GMAIL_USERNAME'],
#     password: ENV['GMAIL_APP_PASSWORD'],
#     authentication: 'plain',
#     enable_starttls_auto: true
#   }
#
#   layout 'mailer'
# end

# app/mailers/application_mailer.rb
class ApplicationMailer < ActionMailer::Base
  default from: "hello@bridgingmind.org"  # Your Hostinger email

  # Hostinger SMTP configuration
  self.delivery_method = :smtp
  self.smtp_settings = {
    address: "smtp.hostinger.com",
    port: 587,
    domain: "bridgingmind.org",  # Your domain
    user_name: "hello@bridgingmind.org",  # Full email: hello@bridgingmind.org
    password: "Mmuzahid@1",  # Your Hostinger email password
    authentication: "plain",
    enable_starttls_auto: true,
    openssl_verify_mode: "none"
  }
  layout "mailer"
end