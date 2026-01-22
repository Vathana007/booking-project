class CreateBuses < ActiveRecord::Migration[8.1]
  def change
    create_table :buses do |t|
      t.string :company
      t.string :from
      t.string :to
      t.date :date
      t.string :departure_time
      t.string :arrival_time
      t.decimal :price
      t.integer :seat_available
      t.string :bus_type
      t.float :rating
      t.text :amenities

      t.timestamps
    end
  end
end
