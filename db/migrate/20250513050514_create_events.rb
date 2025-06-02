class CreateEvents < ActiveRecord::Migration[7.2]
  def change
    create_table :events do |t|
      t.string :name
      t.date :date
      t.string :time
      t.decimal :price
      t.text :description

      t.timestamps
    end
  end
end
