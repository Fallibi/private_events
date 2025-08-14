Rails.application.routes.draw do
  devise_for :users
  root 'events#index'
  
  resources :events, only: [:index, :show, :new, :create] do
    resources :attendances, only: [:create, :destroy]
    resources :invitations, only: [:create, :destroy]
  end
  
  resources :users, only: [:show]
  get "up" => "rails/health#show", as: :rails_health_check
end
