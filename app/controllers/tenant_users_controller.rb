class TenantUsersController < ApplicationController
  before_action :set_tenant_user, only: %i[ show edit update destroy ]

  # GET /tenant_users or /tenant_users.json
  def index
    @tenant_users = TenantUser.all
  end

  # GET /tenant_users/1 or /tenant_users/1.json
  def show
  end

  # GET /tenant_users/new
  def new
    @tenant_user = TenantUser.new
  end

  # GET /tenant_users/1/edit
  def edit
  end

  # POST /tenant_users or /tenant_users.json
  def create
    @tenant_user = TenantUser.new(tenant_user_params)

    respond_to do |format|
      if @tenant_user.save
        format.html { redirect_to @tenant_user, notice: "Tenant user was successfully created." }
        format.json { render :show, status: :created, location: @tenant_user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @tenant_user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /tenant_users/1 or /tenant_users/1.json
  def update
    respond_to do |format|
      if @tenant_user.update(tenant_user_params)
        format.html { redirect_to @tenant_user, notice: "Tenant user was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @tenant_user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @tenant_user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /tenant_users/1 or /tenant_users/1.json
  def destroy
    @tenant_user.destroy!

    respond_to do |format|
      format.html { redirect_to tenant_users_path, notice: "Tenant user was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_tenant_user
      @tenant_user = TenantUser.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def tenant_user_params
      params.expect(tenant_user: [ :tenant_id, :user_id ])
    end
end
