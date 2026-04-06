# frozen_string_literal: true

class Users::PasswordsController < Devise::PasswordsController
  include Users::InertiaAuthProps
  # GET /resource/password/new
  def new
    render inertia: "auth/passwords/new", props: password_request_props
  end

  # POST /resource/password
  # def create
  #   super
  # end

  # GET /resource/password/edit?reset_password_token=abcdef
  def edit
    render inertia: "auth/passwords/edit", props: password_reset_props
  end

  # PUT /resource/password
  # def update
  #   super
  # end

  # protected

  # def after_resetting_password_path_for(resource)
  #   super(resource)
  # end

  # The path used after sending reset password instructions
  # def after_sending_reset_password_instructions_path_for(resource_name)
  #   super(resource_name)
  # end

  def password_request_props
    {
      routes: {
        create: inertia_route(:post, devise_route(:password))
      }.merge(auth_navigation_routes)
    }
  end

  def password_reset_props
    {
      routes: {
        update: inertia_route(:put, devise_route(:password)),
        request: inertia_route(:get, devise_route(:password, prefix: :new))
      }.merge(auth_navigation_routes),
      reset_password_token: reset_password_token_param
    }
  end

  def respond_with(resource, _opts = {})
    return super unless resource.respond_to?(:errors) && resource.errors.present?

    if action_name == "create"
      redirect_to new_user_password_url, inertia: { errors: inertia_errors(resource) }
    else
      props = password_reset_props.merge(errors: inertia_errors(resource))
      props[:reset_password_token] ||= reset_password_token_param
      redirect_to edit_user_password_url(reset_password_token: props[:reset_password_token]), inertia: { errors: inertia_errors(resource) }
    end
  end
end
