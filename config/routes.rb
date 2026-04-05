Rails.application.routes.draw do
  devise_for :users

  root "pages#home"

  get "dashboard", to: "dashboard#index", as: :dashboard

  resources :research_sessions do
    member do
      post :generate_step
      get :generate_step, to: "research_sessions#show"
    end
    resource :report, only: [ :show, :create ] do
      member do
        get :download_pdf
        get :download_docx
      end
    end
  end

  resources :thinking_sessions, only: [ :index, :create, :show ]
  resources :explanations, only: [ :index, :create, :show ]

  # Admin / Teacher dashboard routes
  namespace :admin do
    root to: "dashboard#index"
    resources :sessions, only: [ :index, :show ] do
      resources :feedbacks, only: [ :create ]
    end
    resources :users, only: [ :index, :show ]
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
