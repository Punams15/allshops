class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Redirect after login/signup
  def after_sign_in_path_for(resource)
    root_path
  end

  def after_sign_up_path_for(resource)
    root_path
  end

  # Use your branded layout for Devise pages too
  layout :layout_by_resource

  # Permit additional parameters for Devise (name)
  before_action :configure_permitted_parameters, if: :devise_controller?

  private

  def layout_by_resource
    devise_controller? ? "application" : "application"
  end

  protected

  def configure_permitted_parameters
    # Allow :name during sign up and account update
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name])
  end
end

