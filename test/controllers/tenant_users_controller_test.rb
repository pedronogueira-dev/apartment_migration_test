require "test_helper"

class TenantUsersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tenant_user = tenant_users(:one)
  end

  test "should get index" do
    get tenant_users_url
    assert_response :success
  end

  test "should get new" do
    get new_tenant_user_url
    assert_response :success
  end

  test "should create tenant_user" do
    assert_difference("TenantUser.count") do
      post tenant_users_url, params: { tenant_user: { tenant_id: @tenant_user.tenant_id, user_id: @tenant_user.user_id } }
    end

    assert_redirected_to tenant_user_url(TenantUser.last)
  end

  test "should show tenant_user" do
    get tenant_user_url(@tenant_user)
    assert_response :success
  end

  test "should get edit" do
    get edit_tenant_user_url(@tenant_user)
    assert_response :success
  end

  test "should update tenant_user" do
    patch tenant_user_url(@tenant_user), params: { tenant_user: { tenant_id: @tenant_user.tenant_id, user_id: @tenant_user.user_id } }
    assert_redirected_to tenant_user_url(@tenant_user)
  end

  test "should destroy tenant_user" do
    assert_difference("TenantUser.count", -1) do
      delete tenant_user_url(@tenant_user)
    end

    assert_redirected_to tenant_users_url
  end
end
