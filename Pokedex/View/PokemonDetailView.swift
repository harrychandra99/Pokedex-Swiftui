//
//  PokemonDetailView.swift
//  Pokedex
//
//  Created by Kalvin on 29/10/25.
//

import SwiftUI
import Charts

struct PokemonDetailView: View {
    
    var data: PokemonData
    
    // MARK: - State untuk sprite aktif
    @State private var selectedSprite: String? = nil
    
    var titlePokemon: String { data.name.capitalized }
    var typePokemonSlot1: String { data.types.first?.type.name.capitalized ?? "" }
    var typePokemonSlot2: String { data.types.dropFirst().first?.type.name.capitalized ?? "" }
    
    var mainSprite: String {
        data.sprites.other?.home?.frontDefault
        ?? data.sprites.frontDefault
        ?? ""
    }
    
    // Daftar semua sprite
    var spriteList: [String] {
        [
            data.sprites.frontDefault,
            data.sprites.backDefault,
            data.sprites.frontShiny,
            data.sprites.backShiny,
            data.sprites.other?.home?.frontDefault
        ].compactMap { $0 }
    }
    
    var abilityNames: [Int: String] {
        Dictionary(uniqueKeysWithValues: data.abilities.map { ($0.slot, $0.ability.name.capitalized) })
    }
    
    var colorSlot1: Color {
        PokemonTypeColor.color(typeName: typePokemonSlot1.lowercased())
    }
    
    var colorSlot2: Color {
        typePokemonSlot2.isEmpty
        ? colorSlot1
        : PokemonTypeColor.color(typeName: typePokemonSlot2.lowercased())
    }
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [colorSlot1, colorSlot2],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    
                    // MARK: - Gambar Utama
                    if let url = URL(string: selectedSprite ?? mainSprite) {
                        AsyncImage(url: url) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: 250, maxHeight: 180)
                                .shadow(radius: 10)
                                .padding(.top, 30)
                                .transition(.opacity)
                                .animation(.easeInOut(duration: 0.25), value: selectedSprite)
                        } placeholder: {
                            ProgressView()
                                .frame(height: 160)
                        }
                    }
                    
                    // MARK: - Nama & Tipe
                    VStack(spacing: 10) {
                        Text(titlePokemon)
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.white)
                        
                        HStack(spacing: 10) {
                            CapsuleTypeView(type: typePokemonSlot1, color: colorSlot1)
                            if !typePokemonSlot2.isEmpty {
                                CapsuleTypeView(type: typePokemonSlot2, color: colorSlot2)
                            }
                        }
                    }
                    
                    // MARK: - Abilities
                    VStack(alignment: .leading, spacing: 8) {
                        
//                        NavigationLink("Moves List Click Here") {
//                            PokemonMoveListView(moves: data.moves)
//                        }
//                        .font(.headline)
//                        .foregroundColor(.blue)

                        NavigationLink(value: data.moves) {
                            Text("Moves List Click Here")
                                .font(.headline)
                                .foregroundColor(.blue)
                        }
                        
                        Text("Abilities")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        ForEach(1...3, id: \.self) { slot in
                            HStack {
                                Text("Slot \(slot):")
                                Text(abilityNames[slot] ?? "—")
                                    .fontWeight(.medium)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(12)
                    
                    // MARK: - Stats
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Stats")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        ForEach(data.stats, id: \.stat.name) { stat in
                            StatBarView(
                                statName: stat.stat.name
                                    .replacingOccurrences(of: "-", with: " ")
                                    .capitalized,
                                statValue: stat.baseStat
                            )
                        }
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(12)
                    
                    // MARK: - Sprite Pilihan
                    if !spriteList.isEmpty {
                        VStack(spacing: 12) {
                            Text("Forms / Sprites")
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 14) {
                                    ForEach(spriteList, id: \.self) { sprite in
                                        if let url = URL(string: sprite) {
                                            AsyncImage(url: url) { image in
                                                image
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 80, height: 80)
                                                    .background(
                                                        RoundedRectangle(cornerRadius: 10)
                                                            .fill(selectedSprite == sprite ? .white.opacity(0.4) : .white.opacity(0.2))
                                                    )
                                                    .overlay(
                                                        RoundedRectangle(cornerRadius: 10)
                                                            .stroke(selectedSprite == sprite ? Color.white : Color.clear, lineWidth: 2)
                                                    )
                                                    .onTapGesture {
                                                        withAnimation {
                                                            selectedSprite = sprite
                                                        }
                                                    }
                                            } placeholder: {
                                                ProgressView()
                                                    .frame(width: 80, height: 80)
                                            }
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding()
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    let previewSprites = PokemonSprites(
        frontDefault: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png",
        backDefault: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/back/1.png",
        frontShiny: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/shiny/1.png",
        backShiny: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/back/shiny/1.png",
        other: PokemonSprites.OtherSprites(
            dreamWorld: nil,
            home: PokemonSprites.OtherSprites.HomeSprites(
                frontDefault: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/1.png"
            ),
            officialArtwork: nil
        )
    )
    
    let previewAbilities = [
        PokemonAbility(ability: NamedAPIResource(name: "Overgrow", url: ""), isHidden: false, slot: 1),
        PokemonAbility(ability: NamedAPIResource(name: "Chlorophyll", url: ""), isHidden: true, slot: 3)
    ]
    
    let previewTypes = [
        PokemonType(slot: 1, type: NamedAPIResource(name: "Grass", url: "")),
        PokemonType(slot: 2, type: NamedAPIResource(name: "Poison", url: ""))
    ]
    
    let previewStats = [
        PokemonStat(baseStat: 45, effort: 0, stat: NamedAPIResource(name: "HP", url: "")),
        PokemonStat(baseStat: 49, effort: 0, stat: NamedAPIResource(name: "Attack", url: "")),
        PokemonStat(baseStat: 49, effort: 0, stat: NamedAPIResource(name: "Defense", url: "")),
        PokemonStat(baseStat: 65, effort: 0, stat: NamedAPIResource(name: "Sp. Atk", url: "")),
        PokemonStat(baseStat: 65, effort: 0, stat: NamedAPIResource(name: "Sp. Def", url: "")),
        PokemonStat(baseStat: 45, effort: 0, stat: NamedAPIResource(name: "Speed", url: ""))
    ]
    
    let previewPokemon = PokemonData(
        id: 1,
        name: "Bulbasaur",
        height: 7,
        weight: 69,
        types: previewTypes,
        sprites: previewSprites,
        moves: [],
        stats: previewStats,
        abilities: previewAbilities
    )
    
    PokemonDetailView(data: previewPokemon)
}
