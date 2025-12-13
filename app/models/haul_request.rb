class HaulRequest < ApplicationRecord
  belongs_to :rider, class_name: 'User'
  belongs_to :driver, class_name: 'User', optional: true

  # Active Storage
  has_many_attached :load_photos

  # Enums
  enum :status, { pending: 0, accepted: 1, declined: 2, completed: 3, cancelled: 4 }

  # Validations
  validates :pickup_address, presence: true
  validates :dropoff_address, presence: true
  validates :load_description, presence: true
  validates :estimated_weight, presence: true, numericality: { greater_than: 0 }
  validates :preferred_pickup_time, presence: true
  validates :load_photos, presence: true
  validates :status, presence: true

  # Geocoding
  geocoded_by :pickup_address, latitude: :pickup_latitude, longitude: :pickup_longitude
  after_validation :geocode_pickup, if: :pickup_address_changed?

  # Calculate distance between pickup and dropoff
  def calculate_distance
    return unless pickup_latitude && pickup_longitude && dropoff_latitude && dropoff_longitude

    distance = Geocoder::Calculations.distance_between(
      [pickup_latitude, pickup_longitude],
      [dropoff_latitude, dropoff_longitude],
      units: :mi
    )
    self.distance_miles = distance.round(2)
  end

  private

  def geocode_pickup
    geocode
  end
end
