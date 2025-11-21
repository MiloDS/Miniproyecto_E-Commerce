class CartController < ApplicationController
  def show
  end

  def add_item
    product = Product.find(params[:product_id])

    line_item = @cart_items.find_by(product: product)

    if line_item
      line_item.quantity += 1
      line_item.save
    else
      LineItem.create(product: product, quantity: 1, cart_id: @cart_id)
    end

    redirect_to cart_path, notice: "Producto agregado al carrito."
  end

  def remove_item
    line_item = @cart_items.find(params[:id])
    line_item.destroy

    redirect_to cart_path, notice: "Producto eliminado del carrito."
  end

  def update_quantity
    line_item = @cart_items.find(params[:id])
    line_item.update(quantity: params[:quantity])

    redirect_to cart_path
  end

  def clear
    @cart_items.destroy_all
    redirect_to cart_path, notice: "Carrito vaciado."
  end
end
