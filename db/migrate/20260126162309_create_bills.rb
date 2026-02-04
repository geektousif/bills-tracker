class CreateBills < ActiveRecord::Migration[8.1]
  def change
    create_table :bills do |t|
      t.references :user, null: false, foreign_key: true

      t.string :name
      t.decimal :amount
      t.string :frequency
      t.integer :due_date_of_month
      t.date :start_date
      t.date :end_date
      t.boolean :is_auto_debit
      t.string :is_active
      t.references :account, null: false, foreign_key: true
      t.references :bill_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
