class ShopsController < ApplicationController
  before_action :set_shop, only: [:edit, :update]

  # GET /shops/new
  def new
    @shop = Shop.new
  end

  # POST /shops
  def create
    @shop = Shop.new(shop_params)
    if @shop.save
      redirect_to root_path, notice: "Shop created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /shops/:id/edit
  def edit
  end

  # PATCH/PUT /shops/:id
  def update
    if @shop.update(shop_params)
      redirect_to root_path, notice: "Shop updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_shop
    @shop = Shop.find(params[:id])
  end

  def shop_params
    params.require(:shop).permit(:name, :description, :owner_id)
  end
end
