class User < ApplicationRecord
  has_many :shops, foreign_key: "owner_id", dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :products, through: :shops

  has_secure_password
end

