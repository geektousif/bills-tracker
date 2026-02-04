class BillType < ApplicationRecord
  belongs_to :user

  has_many :bills
end
