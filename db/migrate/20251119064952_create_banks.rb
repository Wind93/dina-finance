class CreateBanks < ActiveRecord::Migration[8.1]
  def change
    create_table :banks, id: :uuid do |t|
      t.string :name, null: false, limit: 255
      t.string :code, null: false, limit: 30
      t.string :short_name, null: false, limit: 100
      t.boolean :is_active, default: true
      t.string :bin, limit: 20
      t.timestamps
    end

    add_index :banks, :code, unique: true
    add_index :banks, :short_name, unique: true
  end
end
