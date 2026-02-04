class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  validates :email_address, :password, presence: true

  has_many :accounts
  has_many :bill_types
  has_many :bills

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
