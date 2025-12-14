class PokemonsController < ApplicationController
  require 'httparty'

  def index
  end

  def search
    # Pega o nome digitado no input (se estiver vazio, retorna para o index)
    pokemon_name = params[:query]&.downcase

    if pokemon_name.present?
      # Faz a requisição para a PokeAPI
      response = HTTParty.get("https://pokeapi.co/api/v2/pokemon/#{pokemon_name}")

      if response.success?
        # Se achou, salva os dados na variável @pokemon para usar na View
        @pokemon = JSON.parse(response.body)
      else
        # Se deu erro (404), avisa que não achou
        flash.now[:alert] = "Pokemon não encontrado!"
      end
    end

    render :index
  end
end