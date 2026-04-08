class CreateConfigs < ActiveRecord::Migration[8.1]
  def change
    create_table :configs, id: :uuid do |t|
      t.string :name, limit: 200
      t.string :value, limit: 500, default: nil
      t.boolean :is_secret, default: false
      t.string :type, limit: 100
      t.integer :value_type, default: 0, null: false

      t.timestamps
    end
  end
end
