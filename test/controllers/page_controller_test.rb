require "test_helper"

class PageControllerTest < ActionDispatch::IntegrationTest
  test "home is a public marketing page" do
    get root_url

    assert_response :success
    assert_select "title", /LinkNest/
    assert_select "h1", /Turn open tabs into a workspace/
    assert_select "a[href=?]", new_registration_path, text: /Create your account/
    assert_select "a[href=?]", new_session_path, text: "Sign in"
  end

  test "about is public" do
    get page_about_url

    assert_response :success
  end
end
