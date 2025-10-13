Rails.application.routes.draw do
  get "orders/create"
  get "orders/update"
  get "products/new"
  get "products/create"
  get "products/edit"
  get "products/update"
  get "shops/new"
  get "shops/create"
  get "shops/edit"
  get "shops/update"
  get "home/index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Root route
  root "home#index"

  # Add these resource routes for your assignment
  resources :shops, only: [:new, :create, :edit, :update]
  resources :products, only: [:new, :create, :edit, :update]
  resources :orders, only: [:create, :update]
end

