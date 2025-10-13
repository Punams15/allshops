require 'rails_helper'

RSpec.describe Shop, type: :model do
  it 'can be created with valid attributes' do
    shop = Shop.new(name: "Test Shop", location: "Test City")
    expect(shop).to be_valid
  end

  it 'is invalid without a name' do
    shop = Shop.new(name: nil, location: "Test City")
    expect(shop).not_to be_valid
  end

  it 'is invalid without a location' do
    shop = Shop.new(name: "Test Shop", location: nil)
    expect(shop).not_to be_valid
  end
end