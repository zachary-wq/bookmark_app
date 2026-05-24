require "test_helper"

class DashboardsControllerTest < ActionDispatch::IntegrationTest
  test "redirects visitors to sign in" do
    get dashboard_path

    assert_redirected_to new_session_path
  end

  test "shows the signed in dashboard" do
    sign_in_as users(:one)

    get dashboard_path

    assert_response :success
    assert_select "title", /Dashboard/
    assert_select "h1", "Your bookmark dashboard"
    assert_select "form[action=?]", session_path
    assert_select "input[disabled][placeholder=?]", "Search will be available with bookmarks"
  end
end
