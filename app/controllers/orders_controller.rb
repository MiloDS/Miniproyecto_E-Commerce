class OrdersController < ApplicationController
  before_action :authenticate_user!

  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  def show
    @order = current_user.orders.find(params[:id])
  end

  def checkout
    if @cart_items.empty?
      redirect_to cart_path, alert: "Tu carrito está vacío."
      return
    end

    @order = current_user.orders.build(status: "pending")
    @order.total = @cart_total

    if @order.save
      @cart_items.each do |item|
        item.update(order: @order, cart_id: nil)
      end

      redirect_to new_payment_path(order_id: @order.id)
    else
      redirect_to cart_path, alert: "Error al crear el pedido."
    end
  end
end
