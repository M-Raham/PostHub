Rails.application.routes.draw do
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Letter opener web for development email preview
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?

  # API routes
  namespace :api do
    # Authentication routes
    post "auth/register", to: "auth#register"
    post "auth/verify-otp", to: "auth#verify_otp"
    post "auth/resend-otp", to: "auth#resend_otp"
    post "auth/login", to: "auth#login"
    get "auth/me", to: "auth#me"

    # Posts routes
    resources :posts, only: [:index, :show, :create, :update, :destroy]
  end
end
