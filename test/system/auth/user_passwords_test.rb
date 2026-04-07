require "application_system_test_case"
require "uri"

module Auth
  class UserPasswordsTest < ApplicationSystemTestCase
    test "user can obtain password reset instructions and reset their email" do
      user = users(:confirmed_user)

      visit new_user_password_path

      fill_in "password-email", with: user.email

      assert_difference -> { ActionMailer::Base.deliveries.size }, +1 do
        click_button "Email reset instructions"
        assert_current_path new_user_session_path
        assert_text "You will receive an email with instructions on how to reset your password in a few minutes."
      end

      reset_url = ActionMailer::Base.deliveries.last.body.to_s[/http:\/\/[^"\s]+\/users\/password\/edit\?reset_password_token=[^"\s]+/]
      assert_not_nil reset_url

      visit URI.parse(reset_url).request_uri

      fill_in "reset-password", with: "new-password-123"
      fill_in "reset-password-confirmation", with: "new-password-123"
      click_button "Update password"

      assert_current_path root_path

      visit my_profile_path
      assert_text user.email
    end

    test "user can navigate to sign in page" do
      visit new_user_password_path

      click_on "Remembered your password? Sign in"

      assert_current_path new_user_session_path
      assert_text "Sign in to your account"
    end

    test "user can navigate to forgot password page" do
      visit new_user_password_path

      click_on "Need an account? Create one"

      assert_current_path new_user_registration_path
      assert_text "Create your account"
    end
  end
end
