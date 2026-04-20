require "test_helper"

class SeedTest < ActiveSupport::TestCase
  test "invalid Seed item without inside planting month when start method is indoor starting first" do
    seed = Seed.new(
      name: "Paprika",
      brand: "Teszt",
      start_method: :indoor_starting_first,
      recommended_location: :greenhouse,
      when_to_plant_outside: 5,
      quantity_available: 2
    )

    assert_not seed.valid?
    assert_includes seed.errors[:when_to_plant_inside], "can't be blank"
  end

  test "invalid Seed item without recommended location filled out" do
    seed = Seed.new(
      name: "Paradicsom",
      brand: "Teszt2",
      start_method: :indoor_starting_first,
      when_to_plant_inside: 4,
      when_to_plant_outside: 5,
      quantity_available: 2
    )

    assert_not seed.valid?
    assert_includes seed.errors[:recommended_location], "can't be blank"
  end
end
