# frozen_string_literal: true

class Users::ConfirmationsController < Devise::ConfirmationsController
  include Users::InertiaAuthProps

  # GET /resource/confirmation/new
  def new
    render inertia: "auth/confirmations/new", props: confirmation_request_props
  end

  # POST /resource/confirmation
  # def create
  #   super
  # end

  # GET /resource/confirmation?confirmation_token=abcdef
  # def show
  #   super
  # end

  # protected

  # The path used after resending confirmation instructions.
  # def after_resending_confirmation_instructions_path_for(resource_name)
  #   super(resource_name)
  # end

  # The path used after confirmation.
  # def after_confirmation_path_for(resource_name, resource)
  #   super(resource_name, resource)
  # end

  def respond_with(resource, _opts = {})
    if resource.blank? || resource.errors.empty?
      super
    else
      render inertia: "auth/confirmations/show",
        props: confirmation_request_props.merge(errors: inertia_errors(resource)),
        status: :unprocessable_entity
    end
  end

  def confirmation_request_props
    {
      routes: {
        create: inertia_route(:post, devise_route(:confirmation)),
        new: inertia_route(:get, devise_route(:confirmation, prefix: :new))
      }.merge(auth_navigation_routes)
    }
  end
end
