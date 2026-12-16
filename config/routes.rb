Rails.application.routes.draw do
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations:'users/registrations'
  }
  root "home#index"


  resources :employees
  resources :documents
  
  # Pages Routs
  get "about" => "pages#about_us", as: :about
  get "contact" => "pages#contact_us", as: :contact
  get "privacy-policy" => "pages#privacy_policy", as: :privacy_policy
  get "terms-and-conditions" => "pages#terms_and_conditions", as: :terms_and_conditions



  get "up" => "rails/health#show", as: :rails_health_check

end
