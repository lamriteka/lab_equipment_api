Rails.application.routes.draw do
  resources :categories, except: [:new, :edit]
  resources :equipment, except: [:new, :edit]
  resources :maintenance_records, except: [:new, :edit]
end