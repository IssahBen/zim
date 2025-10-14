class CreateEvents < ActiveRecord::Migration[7.1]
  def change
    create_table :events do |t|
      t.string :name
      t.string :location
      t.date :date
      t.time :time
      t.text :description
      t.decimal :price, precision: 10, scale: 2
      t.string :picture
      t.text :rules
      t.integer :attending
      t.integer :guest

      t.timestamps
    end
  end
end
