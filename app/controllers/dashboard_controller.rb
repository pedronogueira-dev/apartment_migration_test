class DashboardController < ApplicationController
  def index
    @tenants = Tenant.order(:subdomain)
    # Same query regardless of tenant/public; if public has no data, it returns empty
    @entry_points = if ENV["USE_MULTI_DB"].present? && Current.tenant.nil?
                      []
    else
                      TenantData::EntryPoint.includes(:entries).order(:serial_nr)
    end
    # When a Turbo Frame requests this action, render only the frame content for fast partial updates.
    respond_to do |format|
      format.html # render the full page (with the frame) for normal navigation
      format.turbo_stream do
        # When the frame submits, replace only the frame’s contents
        render turbo_stream: turbo_stream.replace(
          "entries_frame",
          partial: "dashboard/entries_table",
          locals: { entry_points: @entry_points }
        )
      end
    end
  end

  private
end
