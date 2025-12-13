Rails.application.routes.draw do
  # Root and home
  root "home#index"

  # Auth0 authentication
  get '/auth/auth0/callback' => 'sessions#callback'
  get '/auth/failure' => 'sessions#failure'
  get '/login' => 'sessions#new', as: :login
  delete '/logout' => 'sessions#destroy', as: :logout

  # Profile management
  resource :profile, only: [:edit, :update]

  # Dashboard
  get '/dashboard' => 'dashboards#show', as: :dashboard

  # Haul requests
  resources :haul_requests do
    member do
      patch :accept
      patch :decline
      patch :complete
      patch :cancel
    end
  end

  # Drivers
  get '/drivers' => 'drivers#index', as: :drivers

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
