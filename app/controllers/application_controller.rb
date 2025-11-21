class ApplicationController < ActionController::Base
  before_action :initialize_cart

  private

  def initialize_cart
    @cart_id = session[:cart_id] ||= SecureRandom.uuid
    @cart_items = LineItem.where(cart_id: @cart_id, order_id: nil).includes(:product)
    @cart_total = @cart_items.sum { |item| item.subtotal }
  end
end
