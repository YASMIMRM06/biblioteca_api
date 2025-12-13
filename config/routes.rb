Rails.application.routes.draw do
  post "/login", to: "sessions#create"
  post "/register", to: "sessions#register"

  resources :users
  resources :roles
  resources :books
  resources :borrowings
  resources :notifications

  get "/test_email", to: "test_email#send_email"

  if Rails.env.development?
    mount LetterOpenerWeb::Engine, at: "/letter_opener"
  end
end
