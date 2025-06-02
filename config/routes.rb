Rails.application.routes.draw do
  get "gallary/index"
 
  get "gallary/checkout"
  get "admin/login"
  post "admin/login"
  post "admin/logout"


  resources :events
  get "home/index"
  devise_for :users

  # ✅ Define bookings only once, including payment routes
  resources :bookings do
    member do
      get :payment  # /bookings/:id/payment
      post :process_payment  # /bookings/:id/process_payment
       get :confirmation 
    end
  end
  get "gallary/search", to: "gallary#search", as: :gallary_search
  root to: "home#index"

  # Health and PWA
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
