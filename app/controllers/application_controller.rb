class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  before_action :set_current_tenant
  around_action :switch_tenant_from_param unless  Rails.application.middleware.include?(TenantShardSelector)
  helper_method :current_tenant

  def current_tenant
    Current.tenant
  end

  private

  def set_current_tenant
    Current.tenant = Tenant.find_by(subdomain: ConnectionSwitcher.current_shard)
  end

  # Switch tenant only for the duration of the request, based on ?current_tenant_id=
  # If nil/blank or unknown, we just don't switch (remain in the current/public schema).
  def switch_tenant_from_param
    debugger
    if Current.tenant.present?
      ConnectionSwitcher.switch_shard(Current.tenant.subdomain) { yield }
    else
      ConnectionSwitcher.switch_shard(:default) { yield }
    end
  end
end
