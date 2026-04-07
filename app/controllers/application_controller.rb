class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  inertia_share flash: -> { inertia_flash },
    current_user: -> { current_user&.private_metadata_json }

  def inertia_flash
    flash.to_hash.each_with_object({}) do |(key, value), memo|
      memo[key] = value if value.present?
    end
  end

  def session_props
    {
      can_reset_password: devise_mapping.recoverable?,
      can_register: devise_mapping.registerable?,
      can_remember: devise_mapping.rememberable?,
      routes: {
        create: inertia_route(:post, devise_route(:session)),
        password: inertia_route(:get, devise_route(:password, prefix: :new)),
        registration: inertia_route(:get, devise_route(:registration, prefix: :new)),
        sign_out: inertia_route(:delete, devise_route(:session, prefix: :destroy)),
        resend_confirmation: inertia_route(:get, devise_route(:confirmation, prefix: :new))
      }
    }
  end

  def inertia_request?
    request.headers["X-Inertia"].present?
  end
end
