class EntriesController < ApplicationController
  before_action :set_tenant
  before_action :load_entry, only: %i[show edit update destroy]
  before_action :load_supports, only: %i[index new create edit update]

  def index
    filters = {
      entry_point_id: params[:entry_point_id].presence,
      entry_type_id:  params[:entry_type_id].presence
    }.compact

    @result  = IotData::EntryApi.list(filters:)
    @entries = @result
  end

  def new
    @entry = OpenStruct.new(value: nil, recorded_at: Time.current, entry_point_id: nil, entry_type_id: nil)
  end

  def edit; end

  def create
    entry = IotData::EntryApi.create(attrs: entry_params.to_h.symbolize_keys)
    redirect_to entry_path(entry.id), notice: "Entry created"
  rescue ActiveRecord::RecordInvalid => e
    @entry = OpenStruct.new(entry_params.to_h)
    flash.now[:alert] = e.message
    render :new, status: :unprocessable_entity
  end

  def update
    entry = IotData::EntryApi.update(id: params[:id], attrs: entry_params.to_h.symbolize_keys)
    redirect_to entry_path(entry.id), notice: "Entry updated"
  rescue ActiveRecord::RecordInvalid => e
    @entry ||= IotData::EntryApi.fetch(id: params[:id])
    flash.now[:alert] = e.message
    render :edit, status: :unprocessable_entity
  end

  def destroy
    IotData::EntryApi.destroy(id: params[:id])
    redirect_to entries_path, notice: "Entry deleted"
  end

  private

  def set_tenant
    @tenant = Current.tenant
  end

  def load_entry
    @entry = IotData::EntryApi.fetch(id: params[:id])
  end

  def load_supports
    # TenantData via public API
    points = TenantData::EntryPointApi.list
    @entry_points =
      points.map { |p|
        [
          "#{p.serial_nr} (#{format('%.6f', p.lat)}, #{format('%.6f', p.long)})",
          p.id
        ]
      }
    @entry_points_by_id =
      points.each_with_object({}) do |p, h|
        h[p.id] = { serial_nr: p.serial_nr, lat: p.lat, long: p.long }
      end

    # Host app model
    types = EntryType.order(:key, :name).select(:id, :key, :name)
    @entry_types =
      types.map { |t| [ "#{t.key} — #{t.name}", t.id ] }
    @entry_types_by_id =
      types.each_with_object({}) { |t, h| h[t.id] = { key: t.key, name: t.name } }
  end

  def entry_params
    params.require(:entry).permit(:value, :recorded_at, :entry_point_id, :entry_type_id)
  end
end
