# spec/requests/shops_spec.rb
require 'rails_helper'

RSpec.describe "Shops", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get shops_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    let(:shop) { Shop.create!(name: "Test Shop", location: "Test City") }

    it "returns http success" do
      get shop_path(shop)
      expect(response).to have_http_status(:success)
    end
  end
end