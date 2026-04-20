require "test_helper"

class PlantingTest < ActiveSupport::TestCase
  test "invalid Planting item because missing seed" do
    planting = Planting.new(
      actual_location: 2,
      when_was_planted_outside: Date.new(2026, 4, 14),
      inside_planting_date: Date.new(2026, 4, 14),
      year: 2026,
      notes: "mynotes"
    )

    assert_not planting.valid?
    assert_includes planting.errors[:seed], "must exist"
  end
end
