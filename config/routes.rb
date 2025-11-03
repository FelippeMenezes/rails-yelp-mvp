Rails.application.routes.draw do
  get 'reviews/new'
  root "restaurants#index"

  resources :restaurants, only: [:index, :new, :show, :create] do
    collection do
      get 'top', to: 'restaurants#top'
    end
    resources :reviews, only: [:new, :create]
  end
end
