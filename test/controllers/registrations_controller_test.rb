require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "new" do
    get new_registration_path

    assert_response :success
    assert_select "form[action=?]", registration_path
  end

  test "create registers and signs in a user" do
    assert_difference "User.count", 1 do
      post registration_path, params: {
        user: {
          email_address: "new-user@example.com",
          password: "password",
          password_confirmation: "password"
        }
      }
    end

    assert_redirected_to dashboard_path
    assert cookies[:session_id]
  end

  test "create with invalid details renders form errors" do
    assert_no_difference "User.count" do
      post registration_path, params: {
        user: {
          email_address: users(:one).email_address,
          password: "password",
          password_confirmation: "different"
        }
      }
    end

    assert_response :unprocessable_entity
    assert_select "[role=?]", "alert", /Email address has already been taken/
    assert_select "[role=?]", "alert", /Password confirmation doesn't match/
  end
end
