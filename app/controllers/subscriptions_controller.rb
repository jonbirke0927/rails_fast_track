# frozen_string_literal: true

class SubscriptionsController < ApplicationController
  before_action :authenticate_user!

  def index
    unless current_user.is_subscribed?
      redirect_to my_profile_path, flash: {alert: "Your Stripe subscription is not active yet."}
      return
    end

    portal_session = current_user.payment_processor.billing_portal(return_url: my_profile_url)

    if inertia_request?
      inertia_location portal_session.url
    else
      redirect_to portal_session.url, allow_other_host: true, status: :see_other
    end
  end
end
