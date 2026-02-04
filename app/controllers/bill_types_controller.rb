class BillTypesController < ApplicationController
  before_action :set_bill_type, only: %i[ show edit update destroy ]



  # GET /bill_types or /bill_types.json
  def index
    @bill_types = Current.user.bill_types
  end

  # GET /bill_types/1 or /bill_types/1.json
  def show
  end

  # GET /bill_types/new
  def new
    @bill_type = Current.user.bill_types.new
  end

  # GET /bill_types/1/edit
  def edit
  end

  # POST /bill_types or /bill_types.json
  def create
    @bill_type = Current.user.bill_types.new(bill_type_params)

    respond_to do |format|
      if @bill_type.save
        format.html { redirect_to @bill_type, notice: "Bill type was successfully created." }
        format.json { render :show, status: :created, location: @bill_type }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @bill_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /bill_types/1 or /bill_types/1.json
  def update
    respond_to do |format|
      if @bill_type.update(bill_type_params)
        format.html { redirect_to @bill_type, notice: "Bill type was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @bill_type }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @bill_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /bill_types/1 or /bill_types/1.json
  def destroy
    @bill_type.destroy!

    respond_to do |format|
      format.html { redirect_to bill_types_path, notice: "Bill type was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_bill_type
      @bill_type = Current.user.bill_types.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def bill_type_params
      params.expect(bill_type: [ :name ])
    end
end
