class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  around_action :switch_tenant_from_param

  private

  # Switch tenant only for the duration of the request, based on ?current_tenant_id=
  # If nil/blank or unknown, we just don't switch (remain in the current/public schema).
  def switch_tenant_from_param
    tenant = params[:current_tenant_id].presence
    if tenant.present? && Apartment.tenant_names.include?(tenant)
      Apartment::Tenant.switch(tenant) { yield }
    else
      yield
    end
  end
end
