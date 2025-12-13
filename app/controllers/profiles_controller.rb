class ProfilesController < ApplicationController
  def edit
    @user = current_user
    @driver_profile = @user.driver_profile || @user.build_driver_profile
  end

  def update
    @user = current_user

    if @user.update(user_params)
      # Update or create driver profile if user is a driver
      if @user.driver? || @user.both?
        if driver_profile_params.present?
          if @user.driver_profile
            @user.driver_profile.update(driver_profile_params)
          else
            @user.create_driver_profile(driver_profile_params)
          end
        end
      end

      @user.update(profile_complete: true)
      redirect_to dashboard_path, notice: 'Profile updated successfully'
    else
      @driver_profile = @user.driver_profile || @user.build_driver_profile
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :phone, :role)
  end

  def driver_profile_params
    params.require(:user).permit(
      driver_profile_attributes: [
        :vehicle_type, :bed_length, :bed_width,
        :max_weight_lbs, :rate_per_mile, :available,
        :latitude, :longitude, :vehicle_photo
      ]
    )[:driver_profile_attributes]
  end
end
