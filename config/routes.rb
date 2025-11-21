Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  resources :products

  # Cart routes
  get "cart", to: "cart#show", as: :cart
  post "cart/add_item", to: "cart#add_item", as: :cart_add_item
  delete "cart/remove_item/:id", to: "cart#remove_item", as: :cart_remove_item
  patch "cart/update_quantity/:id", to: "cart#update_quantity", as: :cart_update_quantity
  delete "cart/clear", to: "cart#clear", as: :cart_clear

  resources :orders, only: [ :index, :show ] do
    collection do
      post "checkout"
    end
  end

  resources :payments, only: [ :new, :create ] do
    get "success", on: :collection
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
