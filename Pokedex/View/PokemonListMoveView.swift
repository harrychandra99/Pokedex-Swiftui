//
//  PokemonMoveView.swift
//  Pokedex
//
//  Created by Kalvin on 05/11/25.
//

import SwiftUI

struct PokemonListMoveView: View {
    
    let moves: [PokemonMoves]
        
        var body: some View {
            List(moves, id: \.move.name) { move in
                NavigationLink(value: move) {
                    Text(move.move.name.capitalized)
                }
            }
            .navigationTitle("Moves List")

        }
}

#Preview {
    let sampleMoves: [PokemonMoves] = [
        PokemonMoves(move: NamedAPIResource(name: "tackle", url: "https://pokeapi.co/api/v2/move/1")),
        PokemonMoves(move: NamedAPIResource(name: "vine-whip", url: "https://pokeapi.co/api/v2/move/22")),
        PokemonMoves(move: NamedAPIResource(name: "ember", url: "https://pokeapi.co/api/v2/move/52"))
    ]

    PokemonMoveListView(moves: sampleMoves)
}
