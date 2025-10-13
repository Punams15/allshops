# spec/requests/products_spec.rb
require 'rails_helper'

RSpec.describe "Products", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get products_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    let(:product) { Product.create!(name: "Test Product", price: 10.0) }

    it "returns http success" do
      get product_path(product)
      expect(response).to have_http_status(:success)
    end
  end
end

