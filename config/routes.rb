Rails.application.routes.draw do
  root 'bgm#home'
  get 'about', to: 'bgm#about'
  # get 'contacts', to: 'bgm#contacts'
  get '/contacts', to: 'contacts#contacts'
  post '/submit_contact', to: 'contacts#submit_contact'
  get '/pages/:slug', to: 'pages#show', as: 'page'

  resources :contacts, only: [:new, :create]
end
