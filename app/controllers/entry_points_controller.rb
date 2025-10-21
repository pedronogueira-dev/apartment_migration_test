class EntryPointsController < ApplicationController
  before_action :set_entry_point, only: %i[ show edit update destroy ]

  # GET /entry_points or /entry_points.json
  def index
    @entry_points = TenantData::EntryPointApi.list
  end

  # GET /entry_points/1 or /entry_points/1.json
  def show
  end

  # GET /entry_points/new
  def new
    @entry_point = Tenant::EntryPoint.new
  end

  # GET /entry_points/1/edit
  def edit
  end

  # POST /entry_points or /entry_points.json
  def create
    @entry_point = Tenant::EntryPointApi.create(entry_point_params)

    respond_to do |format|
      if @entry_point.persisted?
        format.html { redirect_to @entry_point, notice: "Entry point was successfully created." }
        format.json { render :show, status: :created, location: @entry_point }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @entry_point.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /entry_points/1 or /entry_points/1.json
  def update
    respond_to do |format|
      if Tenant::EntryPointApi.update(id: @entry_point.id, params: entry_point_params)
        format.html { redirect_to @entry_point, notice: "Entry point was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @entry_point }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @entry_point.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /entry_points/1 or /entry_points/1.json
  def destroy
    @entry_point.destroy!

    respond_to do |format|
      format.html { redirect_to entry_points_path, notice: "Entry point was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_entry_point
      @entry_point = Tenant::EntryPointApi.fetch(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def entry_point_params
      params.expect(entry_point: [ :serial_nr, :lat, :long ])
    end
end
