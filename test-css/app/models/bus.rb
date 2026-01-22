class Bus < ApplicationRecord
  
  validates :company, presence: true
  validates :from, presence: true
  validates :to, presence: true
  validates :date, presence: true
  validates :departure_time, presence: true
  validates :arrival_time, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :seat_available, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :bus_type, presence: true 
  validates :rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true
  validates :amenities, presence: true

  serialize :amenities, coder: JSON

end