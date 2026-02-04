class CreateAccounts < ActiveRecord::Migration[8.1]
  def change
    create_table :accounts do |t|
      t.references :user, null: false, foreign_key: true

      t.string :nickname
      t.string :bank_name
      t.string :account_type
      t.boolean :is_active

      t.timestamps
    end
  end
end
