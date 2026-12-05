Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root "paginas#inicio"

  resources :movimientos, only: [ :index, :show, :new, :create, :edit, :update, :destroy ]
  resources :escuelas, only: [ :new, :create, :index, :show, :edit, :update, :destroy ]
end
