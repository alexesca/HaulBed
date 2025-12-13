class DashboardsController < ApplicationController
  def show
    @user = current_user

    if @user.rider? || @user.both?
      @my_haul_requests = @user.haul_requests_as_rider.order(created_at: :desc)
    end

    if @user.driver? || @user.both?
      @incoming_requests = HaulRequest.where(driver_id: nil, status: :pending).order(created_at: :desc)
      @accepted_jobs = @user.haul_requests_as_driver.where(status: :accepted).order(preferred_pickup_time: :asc)
    end
  end
end
