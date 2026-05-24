require "test_helper"

class PageControllerTest < ActionDispatch::IntegrationTest
  setup { sign_in_as users(:one) }

  test "should get home" do
    get root_url
    assert_response :success
  end

  test "should get about" do
    get page_about_url
    assert_response :success
  end
end
