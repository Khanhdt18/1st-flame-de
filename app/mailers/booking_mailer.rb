class BookingMailer < ApplicationMailer

  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.booking_mailer.booking_confirmation.subject
  #
  def booking_confirmation
    @reservation = params[:reservation]
     
    mail(
      from: "info@1st-flame.com",
      to: @reservation.user.email,
      subject: "1st flame - Your booking has been confirmed"
    )
  end
  def booking_to_confirm
    @reservation = params[:reservation] 

    mail(
      from: "info@1st-flame.com",
      to: @reservation.experience.user.email,
      subject: "1st flame - New booking"
    )
  end
  def booking_to_decline
    @reservation = params[:reservation] 

    mail(
      from: "info@1st-flame.com",
      to: @reservation.user.email,
      subject: "1st flame - Unfortunately, your booking has been declined"
    )
  end
end
