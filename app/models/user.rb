class User < ApplicationRecord
  # Enums
  enum :role, { rider: 0, driver: 1, both: 2 }

  # Associations
  has_one :driver_profile, dependent: :destroy
  has_many :haul_requests_as_rider, class_name: 'HaulRequest', foreign_key: 'rider_id', dependent: :destroy
  has_many :haul_requests_as_driver, class_name: 'HaulRequest', foreign_key: 'driver_id', dependent: :nullify

  # Validations
  validates :auth0_id, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true
  validates :role, presence: true
end
