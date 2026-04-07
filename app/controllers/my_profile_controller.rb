# frozen_string_literal: true

class MyProfileController < ApplicationController
  include Users::InertiaAuthProps

  before_action :authenticate_user!

  def index
    render inertia: "my_profile/index", props: {
      user: user_payload,
      routes: {
        checkout: inertia_route(:get, checkout_path),
        subscriptions: inertia_route(:get, subscriptions_path)
      }
    }
  end

  private

  def user_payload
    {
      email: current_user.email,
      subscribed: current_user.is_subscribed?,
      confirmed_at: format_timestamp(current_user.confirmed_at),
      current_sign_in_at: format_timestamp(current_user.current_sign_in_at),
      last_sign_in_at: format_timestamp(current_user.last_sign_in_at),
      created_at: format_timestamp(current_user.created_at)
    }
  end

  def format_timestamp(timestamp)
    timestamp&.in_time_zone&.strftime("%B %-d, %Y at %-I:%M %p %Z")
  end
end
