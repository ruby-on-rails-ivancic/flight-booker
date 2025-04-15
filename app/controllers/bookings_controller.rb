class BookingsController < ApplicationController
  
  def new 
    @flight = Flight.find(params[:flight_id])
    passenger_count = params[:passengers].to_i
    @booking = Booking.new(flight: @flight)
    passenger_count.times { @booking.passengers.build }
  end

  def create
    @booking = Booking.new(booking_params)
    @flight = @booking.flight
    if @booking.save
      redirect_to booking_path(@booking), notice: "Booking created!"
    else 
      render :new, status: :unprocessable_entity, notice: 'Error creating booking.'
    end

  end

  def show
    @booking = Booking.find(params[:id])
  end

  private

  def booking_params
    params.expect(booking: [:flight_id, passengers_attributes: [[:name, :email]]])
  end
end