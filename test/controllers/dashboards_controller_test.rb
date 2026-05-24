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
    assert_select "h1", "Welcome back, One."
    assert_select "[data-testid=?]", "workspace-count", text: "1"
    assert_select "a[href=?]", workspaces_path, minimum: 1
    assert_select "a[href=?]", workspace_path(workspaces(:one)), text: /MyString/
    assert_select "form[action=?]", session_path
    assert_select "input[disabled][placeholder=?]", "Search bookmarks and workspaces"
  end
end
