class Seed < ApplicationRecord
  has_many :plantings

  enum :start_method, { outside_only: 0, indoor_starting_first: 1 }
  enum :recommended_location, { loft_bed: 0, greenhouse: 1, ground: 2 }

  validates :name, :brand, presence: true
  validates :start_method, :recommended_location, presence: true
  validates :when_to_plant_inside, presence: true, if: :indoor_starting_first?
  validates :when_to_plant_outside, presence: true
  validates :quantity_available, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
