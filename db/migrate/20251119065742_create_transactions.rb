class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :transactions, id: :uuid do |t|
      t.references :bank_account, null: false, foreign_key: true, type: :uuid
      t.decimal :amount, null: false, default: 0
      t.integer :status, default: 1
      t.integer :currency, default: 1
      t.uuid :user_id, null: false
      t.integer :s_type, default: 1
      t.string :transaction_code, limit: 30
      t.text :description
      t.jsonb :metadata, default: {}
      t.datetime :occurred_at
      t.decimal :receive_amount, precision: 20, scale: 6
      t.float :currency_rate, precision: 10, scale: 6

      t.timestamps
    end
  end
end
