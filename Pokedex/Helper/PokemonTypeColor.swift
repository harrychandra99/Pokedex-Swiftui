//
//  PokemonTypeColor.swift
//  Pokedex
//
//  Created by Kalvin on 28/10/25.
//

import SwiftUI

enum PokemonTypeColor {
    static func color(typeName: String) -> Color {
        switch typeName {
        case "normal": return .gray
        case "fire": return .red
        case "water": return .blue
        case "electric": return .yellow
        case "grass": return .green
        case "ice": return .cyan
        case "fighting": return .brown
        case "poison": return .purple
        case "ground": return .orange
        case "flying": return .teal
        case "psychic": return .pink
        case "bug": return .green.opacity(0.7)
        case "rock": return .gray.opacity(0.6)
        case "ghost": return .indigo
        case "dragon": return .blue.opacity(0.7)
        case "dark": return .black
        case "steel": return .gray.opacity(0.8)
        case "fairy": return .pink.opacity(0.8)
        default: return .gray
        }
    }
}
