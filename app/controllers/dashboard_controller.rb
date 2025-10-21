class DashboardController < ApplicationController
  def index
  end

  def connections
    render partial: "dashboard/connections_frame", layout: false
  end

  def entries
    selected =
      if params[:current_tenant_id].present?
        Tenant.find_by(id: params[:current_tenant_id])&.subdomain&.to_sym
      else
        current_tenant
      end

    points =
      selected.present? ? TenantData::EntryPointApi.list() : []

    render partial: "dashboard/entries_frame",
           locals: { tenant: selected, entry_points: points },
           layout: false
  end

  private
end
