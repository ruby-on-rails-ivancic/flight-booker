require 'faker'

puts "Clearing old records..."
Airport.destroy_all
# Flight.destroy_all
# Booking.destroy_all
# Passenger.destroy_all

airports = %w[SFO LAX JFK ORD ATL DFW SEA DEN MIA BOS]

airports.each do |code|
  Airport.find_or_create_by(code: code)
end



5000.times do
  departure = Airport.order("RANDOM()").first
  arrival = (Airport.where.not(id: departure.id).order("RANDOM()").first)

  Flight.create!(
    departure_airport: departure,
    arrival_airport: arrival,
    start_datetime: Faker::Time.between(from: 1.day.from_now, to: 2.weeks.from_now),
    duration: rand(90..420) # minutes
  )
end
