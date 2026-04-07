require "application_system_test_case"
require "uri"

module Auth
  class UserConfirmationsTest < ApplicationSystemTestCase
    test "user can obtain confirmation instructions and confirm their email" do
      user = users(:unconfirmed_user)

      visit new_user_confirmation_path

      fill_in "confirmation-email", with: user.email

      assert_difference -> { ActionMailer::Base.deliveries.size }, +1 do
        click_button "Send instructions"
        assert_current_path new_user_session_path
        assert_text "You will receive an email with instructions for how to confirm your email address in a few minutes."
      end

      confirm_url = ActionMailer::Base.deliveries.last.body.to_s[/http:\/\/[^"\s]+\/users\/confirmation\?confirmation_token=[^"\s]+/]
      assert_not_nil confirm_url

      visit URI.parse(confirm_url).request_uri
      assert_text "Your email address has been successfully confirmed."

      fill_in "session-email", with: user.email
      fill_in "session-password", with: "password123"
      click_button "Sign In"

      assert_current_path root_path
      visit my_profile_path
      assert_text user.email
    end

    test "confirm email page displays error when unknown email" do
      visit new_user_confirmation_path

      fill_in "confirmation-email", with: "somerandomemail@email.com"

      assert_difference -> { ActionMailer::Base.deliveries.size }, 0 do
        click_button "Send instructions"
        assert_current_path user_confirmation_path
        assert_text "Email not found"
      end
    end

    test "confirm email page displays error when already confirmed" do
      user = users(:confirmed_user)

      visit new_user_confirmation_path

      fill_in "confirmation-email", with: user.email

      assert_difference -> { ActionMailer::Base.deliveries.size }, 0 do
        click_button "Send instructions"
        assert_current_path user_confirmation_path
        assert_text "Email was already confirmed, please try signing in"
      end
    end

    test "user can navigate to sign in page" do
      visit new_user_confirmation_path

      click_on "Already confirmed? Sign in"

      assert_current_path new_user_session_path
      assert_text "Sign in to your account"
    end

    test "user can navigate to forgot password page" do
      visit new_user_confirmation_path

      click_on "Forgot your password?"

      assert_current_path new_user_password_path
      assert_text "Forgot your password?"
    end

    test "user can navigate to sign up page" do
      visit new_user_confirmation_path

      click_on "Need an account? Register now"

      assert_current_path new_user_registration_path
      assert_text "Create your account"
    end
  end
end
