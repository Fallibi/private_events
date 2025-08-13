Rails.application.routes.draw do
  devise_for :users
  root 'events#index'
  
  resources :events, only: [:index, :show, :new, :create] do
    # Nested routes for attendances
    resources :attendances, only: [:create, :destroy]
  end
  
  resources :users, only: [:show]
  get "up" => "rails/health#show", as: :rails_health_check
end
