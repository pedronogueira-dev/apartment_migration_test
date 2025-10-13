class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  around_action :switch_tenant_from_param

  private

  # Switch tenant only for the duration of the request, based on ?current_tenant_id=
  # If nil/blank or unknown, we just don't switch (remain in the current/public schema).
  def switch_tenant_from_param
    tenant = Tenant.find_by(id: params[:current_tenant_id].presence)

    if tenant.present?
      ConnectionSwitcher.switch_shard(tenant.subdomain) { yield }
    else
      ConnectionSwitcher.switch_shard(:default) { yield }
    end
  end
end
