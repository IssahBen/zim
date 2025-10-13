Rails.application.routes.draw do
  devise_for :organizers

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      post "login", to: "sessions#create"
      post "signup", to: "registrations#create"
      delete "logout", to: "sessions#destroy"
    end
  end

  # Optional: separate signup route for organizers
  devise_scope :organizer do
    post "signup", to: "api/v1/registrations#create"

  end

  # Define root path if needed
  # root "posts#index"
end
