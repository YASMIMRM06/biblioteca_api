Rails.application.routes.draw do
  post "/login", to: "sessions#create"
  post "/register", to: "sessions#register"

  resources :users
  resources :roles
  resources :books
  resources :borrowings
  resources :notifications
end
