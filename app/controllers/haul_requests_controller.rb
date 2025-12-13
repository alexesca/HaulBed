class HaulRequestsController < ApplicationController
  before_action :set_haul_request, only: [:show, :edit, :update, :accept, :decline, :complete, :cancel]

  def index
    @haul_requests = current_user.haul_requests_as_rider.order(created_at: :desc)
  end

  def new
    @haul_request = HaulRequest.new
  end

  def create
    @haul_request = current_user.haul_requests_as_rider.build(haul_request_params)

    if @haul_request.save
      # Geocode dropoff address
      @haul_request.geocoded_by :dropoff_address, latitude: :dropoff_latitude, longitude: :dropoff_longitude
      @haul_request.save

      # Calculate distance
      @haul_request.calculate_distance
      @haul_request.save

      redirect_to @haul_request, notice: 'Haul request created successfully'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @haul_request.update(haul_request_params)
      @haul_request.calculate_distance
      @haul_request.save
      redirect_to @haul_request, notice: 'Haul request updated successfully'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def accept
    if current_user.driver? || current_user.both?
      @haul_request.update(driver: current_user, status: :accepted)
      redirect_to dashboard_path, notice: 'Job accepted successfully'
    else
      redirect_to dashboard_path, alert: 'Only drivers can accept jobs'
    end
  end

  def decline
    if current_user.driver? || current_user.both?
      @haul_request.update(status: :declined)
      redirect_to dashboard_path, notice: 'Job declined'
    else
      redirect_to dashboard_path, alert: 'Only drivers can decline jobs'
    end
  end

  def complete
    if @haul_request.driver == current_user
      @haul_request.update(status: :completed)
      redirect_to dashboard_path, notice: 'Job marked as completed'
    else
      redirect_to dashboard_path, alert: 'Only the assigned driver can complete this job'
    end
  end

  def cancel
    if @haul_request.rider == current_user
      @haul_request.update(status: :cancelled)
      redirect_to dashboard_path, notice: 'Job cancelled'
    else
      redirect_to dashboard_path, alert: 'Only the rider can cancel this job'
    end
  end

  private

  def set_haul_request
    @haul_request = HaulRequest.find(params[:id])
  end

  def haul_request_params
    params.require(:haul_request).permit(
      :pickup_address, :dropoff_address, :load_description,
      :estimated_weight, :preferred_pickup_time, load_photos: []
    )
  end
end
