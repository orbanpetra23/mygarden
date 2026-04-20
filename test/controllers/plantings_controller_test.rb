require "test_helper"

class PlantingsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get plantings_index_url
    assert_response :success
  end

  test "should get new" do
    get plantings_new_url
    assert_response :success
  end

  test "should get create" do
    get plantings_create_url
    assert_response :success
  end

  test "should get edit" do
    get plantings_edit_url
    assert_response :success
  end

  test "should get update" do
    get plantings_update_url
    assert_response :success
  end

  test "should get destroy" do
    get plantings_destroy_url
    assert_response :success
  end
end
