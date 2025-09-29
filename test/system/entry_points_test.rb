require "application_system_test_case"

class EntryPointsTest < ApplicationSystemTestCase
  setup do
    @entry_point = entry_points(:one)
  end

  test "visiting the index" do
    visit entry_points_url
    assert_selector "h1", text: "Entry points"
  end

  test "should create entry point" do
    visit entry_points_url
    click_on "New entry point"

    fill_in "Lat", with: @entry_point.lat
    fill_in "Long", with: @entry_point.long
    fill_in "Serial nr", with: @entry_point.serial_nr
    click_on "Create Entry point"

    assert_text "Entry point was successfully created"
    click_on "Back"
  end

  test "should update Entry point" do
    visit entry_point_url(@entry_point)
    click_on "Edit this entry point", match: :first

    fill_in "Lat", with: @entry_point.lat
    fill_in "Long", with: @entry_point.long
    fill_in "Serial nr", with: @entry_point.serial_nr
    click_on "Update Entry point"

    assert_text "Entry point was successfully updated"
    click_on "Back"
  end

  test "should destroy Entry point" do
    visit entry_point_url(@entry_point)
    click_on "Destroy this entry point", match: :first

    assert_text "Entry point was successfully destroyed"
  end
end
