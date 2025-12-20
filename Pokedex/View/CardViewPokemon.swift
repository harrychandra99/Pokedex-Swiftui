//
//  CardViewPokemon.swift
//  Pokedex
//
//  Created by Kalvin on 23/10/25.
//
import Foundation
import SwiftUI

struct CardViewPokemon: View {
    var titlePokemon: String?
    var typePokemonSlot1: String?
    var typePokemonSlot2: String?
    let imageName: String?
    
    var colorSlot1: Color {
        guard let typeColor1 = typePokemonSlot1?.lowercased() else {
            return.gray
        }
        return PokemonTypeColor.color(typeName: typeColor1)
        
    }
    
    var colorSlot2: Color {
        guard let typeColor2 = typePokemonSlot2?.lowercased() else {
            return.gray
        }
        return PokemonTypeColor.color(typeName: typeColor2)
    }
    
    var body: some View {
        ZStack {
            HStack{
                VStack(alignment:.leading, spacing:10){
                    Text(titlePokemon ?? "Unknown")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    if let typePokemonSlot1 = typePokemonSlot1, !typePokemonSlot1.isEmpty {
                        CapsuleTypeView(type: typePokemonSlot1, color: colorSlot1)
                    }
                    
                    if let typePokemonSlot2 = typePokemonSlot2, !typePokemonSlot2.isEmpty {
                        CapsuleTypeView(type: typePokemonSlot2, color: colorSlot2)
                    }
                }
                .frame(width:100,height: 100, alignment: .leading)
                
                if let imageName = imageName, let url = URL(string: imageName) {
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 50)
                    } placeholder: {
                        ProgressView()
                            .frame(height: 50)
                    }
                }
                
            }
            .padding()
        }
        .background(
            Group {
                if let type2 = typePokemonSlot2, !type2.isEmpty {
                    HStack(spacing: 0) {
                        colorSlot1
                        colorSlot2
                    }
                } else {
                    colorSlot1
                }
            }
        )
        .cornerRadius(12)
    }
}

#Preview {
    VStack {
        CardViewPokemon(
            titlePokemon: "Bulbasaur",
            typePokemonSlot1: "Grass",
            typePokemonSlot2: "Poison",
            imageName: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png"
        )
        CardViewPokemon(
            titlePokemon: "Charmander",
            typePokemonSlot1: "Fire",
            imageName: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/4.png"
        )
        CardViewPokemon(
            titlePokemon: "Squirtle",
            typePokemonSlot1: "Water",
            imageName: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/7.png"
        )
        
    }
}
