# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  include Users::InertiaAuthProps
  # before_action :configure_sign_up_params, only: [:create]
  # before_action :configure_account_update_params, only: [:update]
  before_action :validate_cloudflare_turnstile_token, only: [ :create ]

  # GET /resource/sign_up
  def new
    build_resource({})
    render inertia: "auth/registrations/new", props: registration_props(resource)
  end

  # POST /resource
  def create
    build_resource(sign_up_params)

    if !@valid_turnstile_token
      resource.errors.add(:turnstile_token, "could not be verified") unless @valid_turnstile_token
      clean_up_passwords resource
      set_minimum_password_length
      respond_with resource
    else
      resource.save
      if resource.persisted?
        sync_payment_processor_customer(resource)
        if resource.active_for_authentication?
          set_flash_message! :notice, :signed_up
          sign_up(resource_name, resource)
          respond_with resource, location: after_sign_up_path_for(resource)
        else
          set_flash_message! :notice, :"signed_up_but_#{resource.inactive_message}"
          expire_data_after_sign_in!
          respond_with resource, location: after_inactive_sign_up_path_for(resource)
        end
      else
        clean_up_passwords resource
        set_minimum_password_length
        respond_with resource
      end
    end
  end

  # GET /resource/edit
  def edit
    self.resource = current_user
    # TODO - need to provide indication to user that password updated / new email must be confirmed
    render inertia: "auth/registrations/edit", props: registration_props(resource)
  end

  # PUT /resource
  # def update
  #   super
  # end

  # DELETE /resource
  # def destroy
    # super
  # end

  # GET /resource/cancel
  # Forces the session data which is usually expired after sign
  # in to be expired now. This is useful if the user wants to
  # cancel oauth signing in/up in the middle of the process,
  # removing all OAuth session data.
  # def cancel
  #   super
  # end

  # protected

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_sign_up_params
  #   devise_parameter_sanitizer.permit(:sign_up, keys: [:attribute])
  # end

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_account_update_params
  #   devise_parameter_sanitizer.permit(:account_update, keys: [:attribute])
  # end

  # The path used after sign up.
  # def after_sign_up_path_for(resource)
  #   super(resource)
  # end

  # The path used after sign up for inactive accounts.
  # def after_inactive_sign_up_path_for(resource)
  #   super(resource)
  # end

  private

  def validate_cloudflare_turnstile_token
    return @valid_turnstile_token = true if Rails.env.test? || Rails.env.development?

    cloudflare_turnstile_token = params.dig(:user, :turnstile_token)
    @valid_turnstile_token = cloudflare_turnstile_token.present? && Cloudflare::Client.new.valid_turnstile_token?(cloudflare_turnstile_token)
  end

  def registration_props(form_resource)
    {
      routes: {
        create: inertia_route(:post, devise_route(:registration)),
        update: inertia_route(:put, devise_route(:registration)),
        delete: inertia_route(:delete, devise_route(:registration)),
        cancel: inertia_route(:get, devise_route(:registration, prefix: :cancel))
      }.merge(auth_navigation_routes),
      user: user_payload(form_resource),
      minimum_password_length: resource_class.password_length.min,
      turnstile_site_key: Rails.application.credentials.dig(:cloudflare, :turnstile, :site_key)
    }
  end

  def user_payload(form_resource)
    return {} unless form_resource

    {
      email: form_resource.email.to_s
    }
  end

  def respond_with(resource, _opts = {})
    return super if resource.errors.empty?

    if %w[update destroy].include?(action_name)
      redirect_to edit_user_registration_url, inertia: { errors: inertia_errors(resource) }
    else
      redirect_to new_user_registration_url, inertia: { errors: inertia_errors(resource) }
    end
  end

  def after_inactive_sign_up_path_for(_resource)
    new_session_path(resource_name)
  end

  def after_update_path_for(_resource)
    flash[:notice] = "Account updated successfully."
    edit_user_registration_path
  end

  def sync_payment_processor_customer(resource)
    return if Rails.env.test?
    return unless stripe_configured?

    resource.payment_processor.api_record
  end

  def stripe_configured?
    Rails.application.credentials.dig(:stripe, :secret_key).present?
  end
end
