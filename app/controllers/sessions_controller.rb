class SessionsController < ApplicationController
  skip_before_action :require_login, only: [:new, :callback, :failure]

  def new
    redirect_to '/auth/auth0'
  end

  def callback
    auth_info = request.env['omniauth.auth']

    user = User.find_or_create_by(auth0_id: auth_info['uid']) do |u|
      u.email = auth_info.dig('info', 'email')
      u.name = auth_info.dig('info', 'name')
    end

    session[:user_id] = user.id

    if user.profile_complete?
      redirect_to dashboard_path, notice: 'Successfully logged in!'
    else
      redirect_to edit_profile_path, notice: 'Please complete your profile'
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: 'Logged out successfully'
  end

  def failure
    redirect_to root_path, alert: 'Authentication failed, please try again'
  end
end
