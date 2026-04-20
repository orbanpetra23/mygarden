require "application_system_test_case"

class PlantingsTest < ApplicationSystemTestCase
  test "visiting the index" do
    visit plantings_url
    assert_selector "h1", text: "2026 ültetések"
  end
end
