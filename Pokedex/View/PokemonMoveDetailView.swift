import SwiftUI

struct PokemonMoveDetailView: View {
    
    @StateObject private var viewModel = PokemonMoveDetailViewModel(pokemonService: PokemonService())
    var pokemonMove: PokemonMove
    
    //    // INIT supaya bisa menerima pokemonMove dari luar
    //    init(pokemonMove: PokemonMove) {
    //        _viewModel = StateObject(
    //            wrappedValue: PokemonMoveDetailViewModel(
    ////                pokemonMove: pokemonMove,
    //                pokemonService: PokemonService()
    //            )
    //        )
    //    }
    
    var body: some View {
        ZStack {
            if let moveDetail = viewModel.pokemonMoveDetail {
                PokemonTypeColor.color(typeName: moveDetail.type.name)
                    .ignoresSafeArea()
            } else {
                Color.red.ignoresSafeArea()
            }
            
            VStack {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.gray)
                } else {
                    if let moveDetail = viewModel.pokemonMoveDetail {
                        VStack(spacing: 8) {
                            Text(moveDetail.name.capitalized)
                                .font(.title2)
                                .bold()
                            Text("Power: \(moveDetail.power ?? 0)")
                            Text("Accuracy: \(moveDetail.accuracy ?? 0)%")
                            Text("Priority: \(moveDetail.priority ?? 0)")
                            Text("PP: \(moveDetail.pp)")
                            ForEach(moveDetail.statChange, id: \.stat.id) { statChange in
                                Text("Stat Changes: \(statChange.stat.name) \(statChange.change)")
                            }
                            Text("Target: \(moveDetail.target.name.capitalized)")
                            Text("Type: \(moveDetail.type.name.capitalized)")
                            
                        }
                        .padding()
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                    }
                }
            }
            .onAppear {
                viewModel.setPokemonMove(pokemonMove)
            }
            //            .task {
            //                viewModel.pokemonMove = pokemonMove
            //                await viewModel.fetchPokemonMoveList()
            //            }
        }
    }
}

