class CreateDriverProfiles < ActiveRecord::Migration[7.2]
  def change
    create_table :driver_profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.string :vehicle_type
      t.decimal :bed_length, precision: 5, scale: 2
      t.decimal :bed_width, precision: 5, scale: 2
      t.integer :max_weight_lbs
      t.decimal :rate_per_mile, precision: 5, scale: 2
      t.boolean :available, default: true
      t.decimal :latitude, precision: 10, scale: 6
      t.decimal :longitude, precision: 10, scale: 6

      t.timestamps
    end

    add_index :driver_profiles, [:latitude, :longitude]
  end
end
