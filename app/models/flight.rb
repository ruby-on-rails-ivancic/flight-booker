class Flight < ApplicationRecord
  validates_presence_of :departure_airport, :arrival_airport, :start_datetime, :duration 
  belongs_to :departure_airport, class_name: "Airport"
  belongs_to :arrival_airport, class_name: "Airport"

  scope :on_date, ->(date)  { where(start_datetime: date.all_day) }
  scope :from_airport, ->(airport_id)  { where(departure_airport_id: airport_id) }
  scope :to_airport, ->(airport_id)  { where(arrival_airport_id: airport_id) }
end
