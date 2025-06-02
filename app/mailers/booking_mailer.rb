class BookingMailer < ApplicationMailer
  default from: 'darshidarshan271@gmail.com'

  def confirmation_email(booking)
    @booking = booking
    @user = booking.user
    @event = booking.event

    mail(to: @user.email, subject: "Your booking for #{@event.title} is confirmed!")
  end
end

