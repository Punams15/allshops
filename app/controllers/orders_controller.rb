class OrdersController < ApplicationController
  before_action :set_order, only: [:update]

  # POST /orders
  def create
    @order = Order.new(order_params)
    if @order.save
      redirect_to root_path, notice: "Order created successfully."
    else
      render plain: "Error creating order", status: :unprocessable_entity
    end
  end

  # PATCH/PUT /orders/:id
  def update
    if @order.update(order_params)
      redirect_to root_path, notice: "Order updated successfully."
    else
      render plain: "Error updating order", status: :unprocessable_entity
    end
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end

  def order_params
    params.require(:order).permit(:shop_id, :user_id, :total_price, :status)
  end
end
