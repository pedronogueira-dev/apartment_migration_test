require "application_system_test_case"

class TenantUsersTest < ApplicationSystemTestCase
  setup do
    @tenant_user = tenant_users(:one)
  end

  test "visiting the index" do
    visit tenant_users_url
    assert_selector "h1", text: "Tenant users"
  end

  test "should create tenant user" do
    visit tenant_users_url
    click_on "New tenant user"

    fill_in "Tenant", with: @tenant_user.tenant_id
    fill_in "User", with: @tenant_user.user_id
    click_on "Create Tenant user"

    assert_text "Tenant user was successfully created"
    click_on "Back"
  end

  test "should update Tenant user" do
    visit tenant_user_url(@tenant_user)
    click_on "Edit this tenant user", match: :first

    fill_in "Tenant", with: @tenant_user.tenant_id
    fill_in "User", with: @tenant_user.user_id
    click_on "Update Tenant user"

    assert_text "Tenant user was successfully updated"
    click_on "Back"
  end

  test "should destroy Tenant user" do
    visit tenant_user_url(@tenant_user)
    click_on "Destroy this tenant user", match: :first

    assert_text "Tenant user was successfully destroyed"
  end
end
