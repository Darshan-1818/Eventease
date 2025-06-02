class CreateBookings < ActiveRecord::Migration[7.2]
  def change
    create_table :bookings do |t|
      t.references :event, null: false, foreign_key: true
      t.string :name
      t.integer :age
      t.string :email
      t.string :contact
      t.string :status

      t.timestamps
    end
  end
end
