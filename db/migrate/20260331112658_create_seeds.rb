class CreateSeeds < ActiveRecord::Migration[8.1]
  def change
    create_table :seeds do |t|
      t.string :name
      t.string :brand
      t.integer :start_method
      t.integer :recommended_location
      t.integer :when_to_plant_outside
      t.integer :when_to_plant_inside
      t.integer :quantity_available
      t.text :seed_notes

      t.timestamps
    end
  end
end
