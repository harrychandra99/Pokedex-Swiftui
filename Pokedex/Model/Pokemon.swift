//
//  Pokemon.swift
//  Pokedex
//
//  Created by Kalvin on 21/10/25.
//

import Foundation

//Pokemon List Response
struct PokemonListResponse: Decodable {
    let count: Int?
    let next: String?
    let previous: String?
    let results:[NamedAPIResource]?
    
}

//Named Resource
struct NamedAPIResource: Decodable, Identifiable, Hashable {
    var id = UUID()
    let name: String
    let url: String
    
    enum CodingKeys: String, CodingKey {
        case name = "name"
        case url = "url"
    }
}

// data single pokemon
struct PokemonData: Decodable, Identifiable, Hashable{
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let types: [PokemonType]
    let sprites: PokemonSprites
    let moves: [PokemonMove]
    let stats: [PokemonStat]
    let abilities: [PokemonAbility]
}

// The detailed information for a specific move, fetched in a secondary API call.
struct PokemonMoveDetail: Identifiable, Decodable, Hashable {
    let id: Int?
    let name: String
    let power: Int?
    let accuracy: Int?
    let priority: Int?
    let pp: Int
    let statChange:[StatChanges]
    let target: NamedAPIResource
    let type: NamedAPIResource
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case power
        case accuracy
        case priority
        case pp
        case statChange = "stat_changes"  // snake_case dari API
        case target
        case type
    }
    
}

// Type Pokemon
struct PokemonType: Decodable, Hashable {
    let slot: Int
    let type: NamedAPIResource
}

//// Image Front And Back Pokemon
struct PokemonSprites: Decodable, Hashable {
    let frontDefault: String?
    let backDefault: String?
    let frontShiny: String?
    let backShiny: String?
    let other: OtherSprites?
    
    enum CodingKeys: String, CodingKey {
        case frontDefault = "front_default"
        case backDefault = "back_default"
        case frontShiny = "front_shiny"
        case backShiny = "back_shiny"
        case other
    }
    
    struct OtherSprites: Decodable, Hashable {
        let dreamWorld: DreamWorldSprites?
        let home: HomeSprites?
        let officialArtwork: OfficialArtworkSprites?
        
        enum CodingKeys: String, CodingKey {
            case dreamWorld = "dream_world"
            case home
            case officialArtwork = "official-artwork"
        }
        
        struct DreamWorldSprites: Decodable, Hashable {
            let frontDefault: String?
            enum CodingKeys: String, CodingKey {
                case frontDefault = "front_default"
            }
        }
        
        struct HomeSprites: Decodable, Hashable {
            let frontDefault: String?
            enum CodingKeys: String, CodingKey {
                case frontDefault = "front_default"
            }
        }
        
        struct OfficialArtworkSprites: Decodable, Hashable {
            let frontDefault: String?
            let frontShiny: String?
            
            enum CodingKeys: String, CodingKey {
                case frontDefault = "front_default"
                case frontShiny = "front_shiny"
            }
        }
    }
}


struct PokemonMove: Decodable, Hashable {
    let move: NamedAPIResource
}

struct PokemonAbility: Decodable, Hashable {
    let ability: NamedAPIResource
    let isHidden: Bool
    let slot: Int
    
    enum CodingKeys: String, CodingKey {
        case ability
        case isHidden = "is_hidden"
        case slot
    }
}

struct PokemonStat: Decodable, Hashable, Identifiable {
    var id = UUID()
    let baseStat: Int
    let effort: Int
    let stat: NamedAPIResource
    
    enum CodingKeys: String, CodingKey {
        case baseStat = "base_stat"
        case effort
        case stat
    }
}

// The detailed information for a Type Weakness, fetched in a secondary API call.
struct TypeEffectiveness: Decodable, Hashable {
    let damageRelations: DamageRelations
    
    enum CodingKeys: String, CodingKey {
        case damageRelations = "damage_relations"
    }
}

struct DamageRelations: Decodable, Hashable {
    let doubleDamageFrom: [NamedAPIResource]
    let doubleDamageTo: [NamedAPIResource]
    let halfDamageFrom: [NamedAPIResource]
    let halfDamageTo: [NamedAPIResource]
    let noDamageFrom: [NamedAPIResource]
    let noDamageTo: [NamedAPIResource]
    
    enum CodingKeys: String, CodingKey {
        case doubleDamageFrom = "double_damage_from"
        case doubleDamageTo = "double_damage_to"
        case halfDamageFrom = "half_damage_from"
        case halfDamageTo = "half_damage_to"
        case noDamageFrom = "no_damage_from"
        case noDamageTo = "no_damage_to"
    }
}

struct StatChanges: Decodable, Hashable {
    let change: Int
    let stat: NamedAPIResource
}

