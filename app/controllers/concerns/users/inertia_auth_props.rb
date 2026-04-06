# frozen_string_literal: true

module Users
  module InertiaAuthProps
    extend ActiveSupport::Concern

    private

    def inertia_csrf_props
      {
        param: request_forgery_protection_token,
        token: form_authenticity_token
      }
    end

    def inertia_route(method, url)
      { method: method.to_s, url: url }
    end

    def inertia_errors(resource)
      if resource.instance_of?(ActiveModel::Errors)
        resource.to_hash(true).transform_values do |messages|
          Array(messages).map(&:to_s).first
        end
      else
        resource.errors.to_hash(true).transform_values do |messages|
          Array(messages).map(&:to_s).first
        end
      end
    end

    def reset_password_token_param
      params[:reset_password_token] ||
        params.dig(resource_name, :reset_password_token)
    end

    def devise_route(name, prefix: nil)
      helper_name = [ prefix, resource_name, name, "path" ].compact.join("_")
      helpers.public_send(helper_name)
    end

    def auth_navigation_routes
      {
        sign_in: inertia_route(:get, devise_route(:session, prefix: :new)),
        sign_up: inertia_route(:get, devise_route(:registration, prefix: :new)),
        forgot_password: inertia_route(:get, devise_route(:password, prefix: :new)),
        resend_confirmation: inertia_route(:get, devise_route(:confirmation, prefix: :new))
      }
    end
  end
end
