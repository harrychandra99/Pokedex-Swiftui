//
//  MainListPokedexViewModel.swift
//  Pokedex
//
//  Created by Kalvin on 28/10/25.
//

import Foundation

@MainActor
final class MainListPokedexViewModel: ObservableObject {
    @Published var pokemonData: [PokemonData] = []
    @Published var isLoading = false
    @Published var errorMessage:String?
    
    private let pokemonService: PokemonServiceProtocol
    private let baseURL = "https://pokeapi.co/api/v2/pokemon/"
    
    var nextURL: String?
    var previousURL: String?
    var currentURL: String
    
    init(pokemonService: PokemonServiceProtocol){
        self.pokemonService = pokemonService
        self.currentURL = baseURL
    }
    
    func fetchPokemonList() async {
        isLoading = true
        errorMessage = nil
        
        let url = currentURL
        
        do {
            // Fetch List Pokemon
            let listResponse:PokemonListResponse  = try await pokemonService.fetchData(fromURL: url)
            
            nextURL = listResponse.next
            previousURL = listResponse.previous
            
            
            let detailedPokemons: [PokemonData] = try await withThrowingTaskGroup(of: PokemonData.self) { group in
                if let pokemons = listResponse.results{
                    for pokemon in pokemons{
                        group.addTask {
                            //                            print("Fetching from: \(pokemon.url)")
                            return try await self.pokemonService.fetchData(fromURL: pokemon.url)
                        }
                    }
                }
                
                var results: [PokemonData] = []
                for try await detail in group {
                    results.append(detail)
                }
                
                return results.sorted { $0.id < $1.id }
            }
            
            pokemonData = detailedPokemons
            
        } catch {
            errorMessage = "Failed to load Pokemon List: \(error.localizedDescription)"
            //            print(error)
        }
        isLoading = false
    }
    
    func nextPagePokedex() {
        guard let urlString = nextURL else { return }
        currentURL = urlString
        Task {
            await fetchPokemonList()
        }
    }
    
    func previousPagePokedex() {
        guard let urlString = previousURL else { return }
        currentURL = urlString
        Task {
            await fetchPokemonList()
        }
    }
    
    func homePagePokedex() {
        currentURL = baseURL
        Task {
            await fetchPokemonList()
        }
    }
}
