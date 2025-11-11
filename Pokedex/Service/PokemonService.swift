//
//  PokemonApiService.swift
//  Pokedex
//
//  Created by Kalvin on 22/10/25.
//

import Foundation

class PokemonService: PokemonServiceProtocol {
    
    @Published var pokemons:[PokemonListResponse] = []
    private let decoder: JSONDecoder
    
    init() {
        decoder = JSONDecoder()
    }
    
    //Fetch Data API
    func fetchData<T: Decodable> (fromURL: String) async throws -> T {
        guard let url = URL(string: fromURL) else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
//        print(String(data: data, encoding: .utf8))
        let decodedResponse = try decoder.decode(T.self, from: data)
        return decodedResponse
        
    }
    
//    // Fetch List Pokemon
//    func fetchPokemonList(offset: Int, limit: Int) async throws -> PokemonListResponse {
//        guard let url = URL(string:"\(baseURL)pokemon?offset=\(offset)&limit=\(limit)") else {
//            throw URLError(.badURL)
//        }
//        let (data, _) = try await URLSession.shared.data(from: url)
//        return try decoder.decode(PokemonListResponse.self, from: data)
//    }
//    
//    // Fetch Pokemon Data
//    func fetchPokemonData(id: UUID) async throws -> PokemonData {
//        guard let url = URL(string: "\(baseURL)pokemon/\(id)/") else {
//            throw URLError(.badURL)
//        }
//        let (data, _) = try await URLSession.shared.data(from: url)
//        return try decoder.decode(PokemonData.self, from: data)
//    }
//    
//    
//    // Fetch Type Effect
//    func fetchTypeEffectiveness(id: Int) async throws -> TypeEffectiveness {
//        guard let url = URL(string:"\(baseURL)type/\(id)/") else {
//            throw URLError(.badURL)
//        }
//        let (data, _) = try await URLSession.shared.data(from: url)
//        return try decoder.decode(TypeEffectiveness.self, from: data)
//    }
//    
//    // Fetch Move Can Learn
//    func fetchMoveDetail(id: Int) async throws -> MoveDetail {
//        guard let url = URL(string:"\(baseURL)move/\(id)/") else {
//            throw URLError(.badURL)
//        }
//        let (data, _) = try await URLSession.shared.data(from: url)
//        return try decoder.decode(MoveDetail.self, from: data)
//    }
    
}   
