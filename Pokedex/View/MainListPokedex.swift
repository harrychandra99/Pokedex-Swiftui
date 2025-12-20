import SwiftUI

struct MainListPokedex: View {
    @StateObject private var viewModel = MainListPokedexViewModel(pokemonService: PokemonService())
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            VStack {
                Group {
                    if viewModel.isLoading {
                        ProgressView("Loading Pokémon ...")
                    } else if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    } else {
                        ScrollView {
                            LazyVGrid(columns: columns, spacing: 8) {
                                ForEach(viewModel.pokemonData) { listPokemon in
                                    NavigationLink(value: listPokemon) {
                                        CardViewPokemon(
                                            titlePokemon: listPokemon.name.capitalized,
                                            typePokemonSlot1: listPokemon.types.first?.type.name.capitalized,
                                            typePokemonSlot2: listPokemon.types.dropFirst().first?.type.name.capitalized,
                                            imageName: listPokemon.sprites.frontDefault
                                        )
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }
               
                // MARK: - Pagination Buttons
                HStack(spacing: 20) {
                    if let previousURL = viewModel.previousURL, !previousURL.isEmpty {
                        Button("Previous") {
                            viewModel.previousPagePokedex()
                        }
                    } else {
                        Spacer()
                    }
                    
                    Spacer()
                    
                    Button("Home") {
                        viewModel.homePagePokedex()
                    }
                    
                    Spacer()
                    
                    if let nextURL = viewModel.nextURL, !nextURL.isEmpty {
                        Button("Next") {
                            viewModel.nextPagePokedex()
                        }
                    } else {
                        Spacer()
                    }
                }
                .padding()
            }
            .onAppear {
                Task {
                    await viewModel.fetchPokemonList()
                }
            }
            // MARK: - Navigation to Detail
            .navigationTitle("Pokedex")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: PokemonData.self) { data in
                PokemonDetailView(data: data)
            }
            .navigationDestination(for: [PokemonMove].self) { listMove in
                PokemonListMoveView(listMove: listMove)
            }
            .navigationDestination(for: PokemonMove.self){ moveData in
                PokemonMoveDetailView(pokemonMove: moveData)
                
            }

        }
    }
}

#Preview {
    MainListPokedex()
}
