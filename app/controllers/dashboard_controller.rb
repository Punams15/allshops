# app/controllers/dashboard_controller.rb
class DashboardController < ApplicationController
  def index
    @shops_count = Shop.count
    @products_count = Product.count
  end
end
