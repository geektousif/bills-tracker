json.extract! bill, :id, :name, :amount, :frequency, :due_date_of_month, :start_date, :end_date, :is_auto_debit, :is_active, :account_id_id, :bill_type_id_id, :created_at, :updated_at
json.url bill_url(bill, format: :json)
