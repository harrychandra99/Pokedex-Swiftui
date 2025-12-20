//
//  PokemonMoveView.swift
//  Pokedex
//
//  Created by Kalvin on 05/11/25.
//

import SwiftUI

struct PokemonListMoveView: View {
    
    let listMove: [PokemonMove]
        
        var body: some View {
            List(listMove, id: \.move.name) { listMove in
                NavigationLink(value: listMove) {
                    Text(listMove.move.name.capitalized)
                }
            }
            .navigationTitle("Moves List")

        }
}

#Preview {
    let sampleMoves: [PokemonMove] = [
        PokemonMove(move: NamedAPIResource(name: "tackle", url: "https://pokeapi.co/api/v2/move/1")),
        PokemonMove(move: NamedAPIResource(name: "vine-whip", url: "https://pokeapi.co/api/v2/move/22")),
        PokemonMove(move: NamedAPIResource(name: "ember", url: "https://pokeapi.co/api/v2/move/52"))
    ]

    PokemonListMoveView(listMove: sampleMoves)
}
