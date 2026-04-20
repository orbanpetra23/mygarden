class CreatePlantings < ActiveRecord::Migration[8.1]
  def change
    create_table :plantings do |t|
      t.references :seed, null: false, foreign_key: true
      t.integer :actual_location
      t.date :when_was_planted_outside
      t.date :inside_planting_date
      t.integer :year
      t.text :notes

      t.timestamps
    end
  end
end
