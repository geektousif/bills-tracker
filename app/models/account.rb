class Account < ApplicationRecord
  belongs_to :user

  has_many :bills

  enum :account_type, [ :savings_account, :current_account, :credit_card, :others ]
end
