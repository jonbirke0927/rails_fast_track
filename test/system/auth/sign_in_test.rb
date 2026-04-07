require "application_system_test_case"

module Auth
  class SignInTest < ApplicationSystemTestCase
    test "user can sign in with valid credentials from the sign in form" do
      user = users(:confirmed_user)

      visit new_user_session_path

      fill_in "session-email", with: user.email
      fill_in "session-password", with: "password123"
      click_button "Sign In"

      assert_current_path root_path
      visit my_profile_path
      assert_text user.email
    end

    test "user stays on sign in flow when credentials are incorrect" do
      user = users(:confirmed_user)

      visit new_user_session_path

      fill_in "session-email", with: user.email
      fill_in "session-password", with: "wrong-password"
      click_button "Sign In"

      assert_current_path new_user_session_path
      assert_text "Invalid email or password."

      visit my_profile_path
      assert_current_path new_user_session_path
    end

    test "user can navigate to forgot password page" do
      visit new_user_session_path

      click_on "Forgot your password?"

      assert_current_path new_user_password_path
      assert_text "Enter your email address and we’ll send you a reset link."
    end

    test "user can navigate to sign up page" do
      visit new_user_session_path

      click_on "Create a new account"

      assert_current_path new_user_registration_path
      assert_text "Create your account"
    end

    test "user can navigate to re-confirmation page" do
      visit new_user_session_path

      click_on "Didn't get a confirmation email?"

      assert_current_path new_user_confirmation_path
      assert_text "Resend confirmation instructions"
    end
  end
end
