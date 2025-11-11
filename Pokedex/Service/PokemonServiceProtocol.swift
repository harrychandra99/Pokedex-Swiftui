//
//  PokemonService.swift
//  Pokedex
//
//  Created by Kalvin on 03/11/25.
//

protocol PokemonServiceProtocol {
    func fetchData<T: Decodable> (fromURL: String) async throws -> T
}
