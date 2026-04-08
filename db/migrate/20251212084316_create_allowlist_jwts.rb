class CreateAllowlistJwts < ActiveRecord::Migration[8.1]
  def change
    create_table :allowlist_jwts, id: :uuid do |t|
      t.uuid :user_id, null: false
      t.string :token, null: false
      t.integer :token_type, default: 0, null: false
      t.datetime :exp, null: false
      t.timestamps
    end
    add_index :allowlist_jwts, :token, unique: true
  end
end
