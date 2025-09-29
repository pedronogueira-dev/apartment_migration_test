class ApplicationController < ActionController::Base
  include ModelAliases
  helper ModelAliases
  protect_from_forgery with: :exception

  around_action :switch_tenant_from_param

  private

  # Switch tenant only for the duration of the request, based on ?current_tenant_id=
  # If nil/blank or unknown, we just don't switch (remain in the current/public schema).
  def switch_tenant_from_param
    tenant = Tenant.find_by(id: params[:current_tenant_id].presence)

    if tenant.present?
      Apartment::Tenant.switch(tenant.subdomain) { yield }
    else
      Apartment::Tenant.switch(:default) { yield }
    end
  end
end
