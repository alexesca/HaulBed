class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :auth0_id, null: false
      t.string :email, null: false
      t.string :name
      t.string :phone
      t.integer :role, default: 0, null: false
      t.boolean :profile_complete, default: false

      t.timestamps
    end

    add_index :users, :auth0_id, unique: true
    add_index :users, :email, unique: true
  end
end
