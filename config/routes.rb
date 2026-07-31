Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  resources :posts do
    resources :comments, except: [:index, :show]
    resources :likes, only: [:create, :destroy]
  end

  resources :profiles, only: [:show, :edit, :update]
end