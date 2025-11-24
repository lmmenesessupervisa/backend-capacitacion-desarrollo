Rails.application.routes.draw do
  # Ruta para movimientos del día (DEBE IR ANTES)
  get 'movements/today', to: 'movements#index'

  resources :people
  resources :authorizations
  resources :movements

  # Health check
  get 'health', to: 'application#health'

  root 'application#health'
end
