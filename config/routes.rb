Rails.application.routes.draw do
  get 'cookies', to: "cookies#index"
  get 'cookies/policy', to: "cookies#policy", as: "cookie_policy"
  post "cookies/consent", to: "cookies#consent", as: "cookie_consent"
  get 'terms', to: "terms#index"
  get 'privacy', to: "privacy#index"
  get 'help', to: "help#index"
  get 'impressum', to: "impressum#index"
  get 'communityguideline', to: "communityguideline#index" 
  post 'reservation_payments_paypal/notify', to: "reservation_payments_paypal#notify"
  post 'reservation_payments_paypal', to: "reservation_payments_paypal#create" 

  devise_for :users 
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  root "home#index"

  namespace :api do
    get "/users_by_email" => "users_by_emails#show", as: :users_by_email

    resources :favorites, only: [:create, :destroy]
  end

  get "/experiences/search" => "experiences/search#index"

  resources :experiences, only: :show do
    resources :reservations, only: :new, controller: "experiences/reservations"
  end

  resources :experiences, only: :show do
    resources :reservation_transfer, only: :new, controller: "experiences/reservation_transfer"
  end

  resources :experiences, only: :show do
    resources :reservation_back, only: :new, controller: "experiences/reservation_back" 
  end
  
  resources :experiences, only: :show do
    resources :reservation_other, only: :new, controller: "experiences/reservation_other"
  end

  resources :notifications,  only: [:show, :create, :update]  
  
  resources :reviews,  only: [:new, :show, :create] 

  resources :reservation_payments, only: [:new, :create] 

  resources :profiles, only: [:show, :update]
  
  resources :delivery_details, only: [:show, :update]
 
  resources :accounts, only: [:show, :update]

  resources :passwords, only: [:show, :update]

  resources :payments, only: :index

  resources :reservation_confirmations, only: :show, controller: "reservation_confirmations"  

  put "/clientize/:user_id" => "clientize#update", as: :clientize

  namespace :client do
    get "/dashboard" => "dashboard#index", as: :dashboard
    
    resources :calendar, only: [:new, :create, :show]

    resources :experiences, only: [:new, :create] 

    resources :experiences, only: [:show, :update]

    resources :payments, only: [:index, :new, :create, :update]

    resources :intro, only: [:show, :update]

    resources :reservations, only: [:show, :update]

    resources :reservation_confirmations, only: :show

  end

  namespace :categorize do
    
    resources :photography, only: [:index]

    resources :food, only: [:index] 

    resources :drinks, only: [:index]

    resources :music, only: [:index]

    resources :games, only: [:index]

    resources :decorations, only: [:index]

    resources :mcs, only: [:index]

    resources :make_up, only: [:index]

    resources :venues, only: [:index]

  end

  namespace :inbox do
    get "/" => "inbox#index"
    resources :conversation, only: [:show, :new, :create, :update] 
  end

  namespace :admin do
    resources :experiences, only: [:show, :index, :update, :new] 
  end
end
