Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root "paginas#inicio"

  resources :movimientos
  resources :escuelas
  resources :maestros
end
