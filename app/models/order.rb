class Order < ApplicationRecord
  belongs_to :user
  has_many :line_items, dependent: :destroy
  
  enum status: { pending: 'pending', paid: 'paid', shipped: 'shipped', delivered: 'delivered', cancelled: 'cancelled' }
  
  def calculate_total
    line_items.sum { |item| item.product.price * item.quantity }
  end
end