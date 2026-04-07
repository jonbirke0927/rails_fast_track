require "test_helper"

class MyProfileFlowTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = User.create!(
      email: "profile@example.com",
      password: "password123",
      password_confirmation: "password123",
      confirmed_at: Time.current
    )
  end

  test "authenticated user can load my profile" do
    sign_in @user

    get "/my_profile"

    assert_response :success
    assert_includes response.body, "My Profile"
    assert_includes response.body, @user.email
  end

  test "checkout redirects back when stripe price is not configured" do
    sign_in @user

    Rails.application.credentials.stub(:dig, nil) do
      get "/checkout"
    end

    assert_redirected_to "/my_profile"
    follow_redirect!
    assert_includes response.body, "Stripe checkout is not configured yet."
  end

  test "subscriptions redirects back when user is not subscribed" do
    sign_in @user

    get "/subscriptions"

    assert_redirected_to "/my_profile"
    follow_redirect!
    assert_includes response.body, "Your Stripe subscription is not active yet."
  end
end
