Rails.application.routes.draw do
  get "dashboard/index"
  get "products/index"
  get "products/show"
  get "shops/index"
  get "shops/show"
  # Existing routes
  get "home/index"

  # Reveal health status on /up
  get "up" => "rails/health#show", as: :rails_health_check

  # Shops routes
  resources :shops, only: [:index, :show]

  # Products routes
  resources :products, only: [:index, :show]

  # Custom route
  get '/dashboard', to: 'dashboard#index'

  # Root route
  root "home#index"
end

