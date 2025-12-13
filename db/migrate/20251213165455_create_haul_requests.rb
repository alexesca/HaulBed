class CreateHaulRequests < ActiveRecord::Migration[7.2]
  def change
    create_table :haul_requests do |t|
      t.references :rider, null: false, foreign_key: { to_table: :users }
      t.references :driver, null: true, foreign_key: { to_table: :users }
      t.string :pickup_address, null: false
      t.decimal :pickup_latitude, precision: 10, scale: 6
      t.decimal :pickup_longitude, precision: 10, scale: 6
      t.string :dropoff_address, null: false
      t.decimal :dropoff_latitude, precision: 10, scale: 6
      t.decimal :dropoff_longitude, precision: 10, scale: 6
      t.text :load_description, null: false
      t.integer :estimated_weight
      t.datetime :preferred_pickup_time
      t.integer :status, default: 0, null: false
      t.decimal :distance_miles, precision: 8, scale: 2

      t.timestamps
    end

    add_index :haul_requests, :status
    add_index :haul_requests, [:pickup_latitude, :pickup_longitude]
  end
end
