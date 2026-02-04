json.extract! account, :id, :nickname, :bank_name, :account_type, :is_active, :created_at, :updated_at
json.url account_url(account, format: :json)
