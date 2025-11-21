class PaymentsController < ApplicationController
  before_action :authenticate_user!

  def new
    @order = current_user.orders.find(params[:order_id])

    if @order.status != "pending"
      redirect_to orders_path, alert: "Este pedido ya fue procesado."
      return
    end

    @publishable_key = Rails.application.credentials.dig(:stripe, :publishable_key) || ENV["STRIPE_PUBLISHABLE_KEY"]
  end

  def create
    @order = current_user.orders.find(params[:order_id])

    begin
      payment_intent = Stripe::PaymentIntent.create(
        amount: (@order.total * 100).to_i,
        currency: "usd",
        metadata: { order_id: @order.id }
      )

      @order.update(stripe_payment_intent_id: payment_intent.id)

      render json: { clientSecret: payment_intent.client_secret }
    rescue Stripe::StripeError => e
      render json: { error: e.message }, status: :unprocessable_entity
    end
  end

  def success
    @order = current_user.orders.find(params[:order_id])
    @order.update(status: "paid")

    # Actualizar stock
    @order.line_items.each do |item|
      product = item.product
      product.update(stock: product.stock - item.quantity)
    end

    redirect_to order_path(@order), notice: "Pago exitoso. ¡Gracias por tu compra!"
  end
end
