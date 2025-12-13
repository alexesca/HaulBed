class DriverProfile < ApplicationRecord
  belongs_to :user

  # Active Storage
  has_one_attached :vehicle_photo

  # Validations
  validates :vehicle_type, presence: true
  validates :bed_length, presence: true, numericality: { greater_than: 0 }
  validates :bed_width, presence: true, numericality: { greater_than: 0 }
  validates :max_weight_lbs, presence: true, numericality: { greater_than: 0 }
  validates :rate_per_mile, presence: true, numericality: { greater_than_or_equal_to: 0 }

  # Geocoding - reverse geocode if lat/lng are set manually
  reverse_geocoded_by :latitude, :longitude
end
