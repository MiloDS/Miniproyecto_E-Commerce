class HomeController < ApplicationController
  def index
    @featured_products = Product.where("stock > 0").limit(6)
  end
end
