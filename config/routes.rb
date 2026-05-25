Rails.application.routes.draw do
  post '/auth/register', to: 'auth#register'
  post '/auth/login', to: 'auth#login'

  resources :tasks, only: [:index, :create, :destroy] do
    member do
      patch :complete
    end
  end
end
