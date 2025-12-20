//
//  PokemonMoveDetailViewModel.swift
//  Pokedex
//
//  Created by Kalvin on 05/11/25.
//
import Foundation

@MainActor
final class PokemonMoveDetailViewModel: ObservableObject{
    @Published var pokemonMove: PokemonMove?
    @Published var pokemonMoveDetail: PokemonMoveDetail?
    @Published var isLoading = false
    @Published var errorMessage:String?
    
    private let pokemonService: PokemonServiceProtocol
    
    init(pokemonService: PokemonServiceProtocol){
        self.pokemonService = pokemonService
    }
    
    func setPokemonMove(_ move: PokemonMove) {
        self.pokemonMove = move
        Task {
            await fetchPokemonMoveList()
        }
    }
    
    func fetchPokemonMoveList() async {
        guard let move = pokemonMove else {return}
        isLoading = true
        errorMessage = nil
        
        do {
            // Fetch Detail Move Pokemon
            pokemonMoveDetail = try await pokemonService.fetchData(fromURL: move.move.url)
        } catch {
            errorMessage = "Failed to load Pokemon List: \(error.localizedDescription)"
            print(error)
        }
        isLoading = false
    }
}
