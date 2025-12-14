Rails.application.routes.draw do
  root 'pokemons#index'
  get 'search', to: 'pokemons#search'
end
