class Bill < ApplicationRecord
  validates :name, :amount, :frequency, :due_date_of_month, :start_date, :end_date, :is_auto_debit, :is_active, :account_id, :bill_type_id, presence: true

  belongs_to :user


  belongs_to :account
  belongs_to :bill_type

  enum :frequency, [ :daily, :weekly, :monthly, :quarterly, :half_yearly, :yearly, :one_time ]
end
