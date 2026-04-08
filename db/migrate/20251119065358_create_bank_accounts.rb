class CreateBankAccounts < ActiveRecord::Migration[8.1]
  def change
    create_table :bank_accounts, id: :uuid do |t|
      t.references :bank, null: false, foreign_key: true, type: :uuid
      t.string :account_holder, limit: 100, null: false
      t.string :account_number, limit: 20, null: false
      t.date :expired_date
      t.integer :status, default: 1
      t.integer :card_type, default: 1
      t.uuid :user_id, null: false
      t.decimal :balance, precision: 20, scale: 6, default: 0, null: false
      t.decimal :locked_balance, precision: 20, scale: 6, default: 0, null: false
      t.jsonb :locked_balance_details, default: {}

      t.timestamps
    end
    add_index :bank_accounts, [ :account_number, :bank_id ], unique: true
    add_index :bank_accounts, [ :bank_id, :user_id ], unique: true
  end
end
