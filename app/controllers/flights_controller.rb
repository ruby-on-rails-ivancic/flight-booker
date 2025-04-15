class FlightsController < ApplicationController 
  def index 
    
    @airports = Airport.all
    @available_dates = Flight.distinct.order(:start_datetime).pluck(:start_datetime).map(&:to_date).uniq
    if params[:departure_airport_id].present? && params[:arrival_airport_id].present? && params[:departure_date].present? && params[:passengers].present?
      @flights = Flight
        .on_date(Date.parse(params[:departure_date]))
        .from_airport(params[:departure_airport_id])
        .to_airport(params[:arrival_airport_id])
    end
    if params[:commit] == "Select Flight" && params[:flight_id].blank?
      @flight_selection_error = true
    end
  end

  private

  def flight_params
    params.expect(flight: [ :start_datetime, :departure_date, :departure_airport_id, :arrival_airport_id ])
  end
end