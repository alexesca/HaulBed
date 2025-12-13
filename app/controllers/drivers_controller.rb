class DriversController < ApplicationController
  def index
    @haul_request = HaulRequest.find_by(id: params[:haul_request_id])

    if @haul_request && @haul_request.pickup_latitude && @haul_request.pickup_longitude
      # Find drivers within 25 miles of pickup location
      @drivers = DriverProfile.near(
        [@haul_request.pickup_latitude, @haul_request.pickup_longitude],
        25
      ).where(available: true).includes(:user)
    else
      # Show all available drivers
      @drivers = DriverProfile.where(available: true).includes(:user)
    end
  end
end
