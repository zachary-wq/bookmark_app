require "test_helper"

class PageControllerTest < ActionDispatch::IntegrationTest
  test "home is a public dashboard preview" do
    get root_url

    assert_response :success
    assert_select "title", /LinkNest Dashboard/
    assert_select "h1", "Good morning, Explorer."
    assert_select "h2", /Recently Added/
    assert_select "a[href=?]", new_registration_path, text: /New Workspace/
    assert_select "a[href=?][aria-label=?]", new_session_path, "Sign in"
    assert_select "input[disabled][placeholder=?]", "Search commands, workspaces, links..."
  end

  test "about is public" do
    get page_about_url

    assert_response :success
  end
end
