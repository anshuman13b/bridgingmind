class BgmController < ApplicationController
  layout "homepage"
  def home
  end

  def about
  end

#   def contacts
#     # You can set instance variables for contact info here
#     @ngo_contact = {
#       address: "Your organization address here",
#       phone: "+91-XXXXXXXXXX",
#       email: "info@yourorganization.org"
#     }
#   end
#
#   def submit_contact
#     # Handle form submission
#     name = params[:name]
#     email = params[:email]
#     phone = params[:phone]
#     subject = params[:subject]
#     message = params[:message]
#
#     # TODO: Add your email sending logic here
#     # For example, using ActionMailer
#
#     # For now, just redirect with success message
#     flash[:success] = "Thank you for your message! We'll get back to you soon."
#     redirect_to contacts_path
#   rescue => e
#     flash[:error] = "There was an error sending your message. Please try again."
#     redirect_to contacts_path
#   end
end
