class CreateBankAccountLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :bank_account_logs, id: :uuid do |t|
      t.references :bank_account, null: false, foreign_key: true, type: :uuid
      t.decimal :amount, null: false, default: 0
      t.decimal :old_balance, null: false, default: 0
      t.decimal :new_balance, null: false, default: 0
      t.string :source_action, limit: 50
      t.uuid :source_object_id

      t.timestamps
    end
  end
end
