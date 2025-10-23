Rails.application.routes.draw do
  # Root route
  root "home#index"

  # Devise authentication routes
devise_for :users, controllers: {
  sessions: "users/sessions",
  registrations: "users/registrations"
}

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Resource routes
  resources :shops, only: [:new, :create, :edit, :update]
  resources :products, only: [:new, :create, :edit, :update]
  resources :orders, only: [:create, :update]

  # Optional direct access to home#index
  get "home/index"
end

