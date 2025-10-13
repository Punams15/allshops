class Shop < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :products, dependent: :destroy
end

