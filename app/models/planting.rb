class Planting < ApplicationRecord
  belongs_to :seed

  validates :year, presence: true
  validates :actual_location, presence: true,
            numericality: {
              only_integer: true,
              greater_than_or_equal_to: 1,
              less_than_or_equal_to: 10
            }
end
