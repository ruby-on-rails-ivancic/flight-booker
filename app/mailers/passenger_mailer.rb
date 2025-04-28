class PassengerMailer < ApplicationMailer
  default from: "bookings@flightbooker.com"

  def booking_email(passenger, booking)
    @passenger = passenger
    @booking = booking
    @flight = @booking.flight

    mail(to: @passenger.email, subject: "Congratulations! Your booking is confirmed.")
  end
end
