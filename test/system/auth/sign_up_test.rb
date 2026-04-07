require "application_system_test_case"

module Auth
  class SignUpTest < ApplicationSystemTestCase
    test "user can sign up with valid credentials from the sign up form" do
      visit new_user_registration_path

      fill_in "registration-email", with: "somerandomemail@email.com"
      fill_in "registration-password", with: "password123"
      fill_in "registration-password-confirmation", with: "password123"
      click_button "Create account"

      assert_current_path new_user_session_path
      assert_text "A message with a confirmation link has been sent to your email address. Please follow the link to activate your account."

      visit my_profile_path
      assert_current_path new_user_session_path
    end

    test "user stays on sign up flow when password is invalid" do
      visit new_user_registration_path

      fill_in "registration-email", with: "somerandomemail@email.com"
      fill_in "registration-password", with: "pass"
      fill_in "registration-password-confirmation", with: "pass"
      click_button "Create account"

      assert_current_path new_user_registration_path
      assert_text "Password is too short (minimum is 6 characters)"

      visit my_profile_path
      assert_current_path new_user_session_path
    end

    test "user stays on sign up flow when passwords do not match" do
      visit new_user_registration_path

      fill_in "registration-email", with: "somerandomemail@email.com"
      fill_in "registration-password", with: "password123"
      fill_in "registration-password-confirmation", with: "password12"
      click_button "Create account"

      assert_current_path new_user_registration_path
      assert_text "Password confirmation doesn't match Password"

      visit my_profile_path
      assert_current_path new_user_session_path
    end

    test "user stays on sign up flow when email is taken" do
      taken_user = users(:confirmed_user)

      visit new_user_registration_path

      fill_in "registration-email", with: taken_user.email
      fill_in "registration-password", with: "password123"
      fill_in "registration-password-confirmation", with: "password12"
      click_button "Create account"

      assert_current_path new_user_registration_path
      assert_text "Email has already been taken"

      visit my_profile_path
      assert_current_path new_user_session_path
    end

    test "user can navigate to sign in page" do
      visit new_user_registration_path

      click_on "Already have an account? Sign in"

      assert_current_path new_user_session_path
      assert_text "Sign in to your account"
    end

    test "user can navigate to forgot password page" do
      visit new_user_registration_path

      click_on "Forgot your password?"

      assert_current_path new_user_password_path
      assert_text "Enter your email address and we’ll send you a reset link."
    end
  end
end
