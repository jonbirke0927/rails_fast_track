# frozen_string_literal: true

class CheckoutsController < ApplicationController
  before_action :authenticate_user!

  def index
    if current_user.payment_processor&.subscribed?
      redirect_to my_profile_path, flash: { alert: "Your Stripe subscription is already active." }
      return
    end

    unless stripe_checkout_price_id.present?
      redirect_to my_profile_path, flash: { alert: "Stripe checkout is not configured yet." }
      return
    end

    checkout_session = current_user.payment_processor.checkout(
      mode: "subscription",
      line_items: [
        { price: stripe_checkout_price_id, quantity: 1 }
      ],
      allow_promotion_codes: false,
      success_url: checkout_return_url,
      cancel_url: my_profile_url
    )

    if inertia_request?
      inertia_location checkout_session.url
    else
      redirect_to checkout_session.url, allow_other_host: true, status: :see_other
    end
  end

  def return
    current_user.payment_processor.sync_subscriptions

    if current_user.payment_processor&.subscribed?
      redirect_to my_profile_path, flash: { success: "Successfully subscribed with Stripe." }
    else
      redirect_to my_profile_path, flash: { alert: "Stripe checkout has not finished processing yet. Please try again in a moment." }
    end
  end

  private

  def stripe_checkout_price_id
    Rails.application.credentials.dig(:stripe, :flat_price_id_v1).presence
  end
end
