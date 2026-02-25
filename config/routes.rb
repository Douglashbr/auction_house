require "sidekiq/web"

Rails.application.routes.draw do
  resources :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  namespace :api do
    namespace :v1 do
      post "login", to: "auth#login"
      resources :auctions
      resources :users
    end
  end

  # Add Basic Auth protection (example)
  Sidekiq::Web.use Rack::Auth::Basic do |username, password|
    # Replace with your actual credentials or a more robust auth solution
    username == "sidekiq_user" && password == "your_password"
  end

  mount Sidekiq::Web => "/sidekiq"
end
