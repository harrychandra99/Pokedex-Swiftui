import SwiftUI

struct StatBarView: View {
    var statName: String
    var statValue: Int
    
    // Maksimum base stat per kategori
    var maxStatForType: Double {
        switch statName.lowercased() {
        case "hp": return 255
        case "attack": return 181
        case "defense": return 230
        case "sp. atk", "sp atk", "special attack": return 180
        case "sp. def", "sp def", "special defense": return 230
        case "speed": return 200
        default: return 255
        }
    }
    
    var progress: Double {
        min(Double(statValue) / maxStatForType, 1.0)
    }
    
    var statColor: Color {
        let hue = 0.33 * progress // 0 = merah → hijau
        return Color(hue: hue, saturation: 1.0, brightness: 1.0)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(statName.uppercased())
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Spacer()
                Text("\(statValue)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.gray.opacity(0.15))
                        .frame(height: 10)
                    
                    RoundedRectangle(cornerRadius: 8)
                        .fill(statColor)
                        .frame(
                            width: geometry.size.width * CGFloat(progress),
                            height: 10
                        )
                        .animation(.easeInOut(duration: 0.4), value: statValue)
                }
            }
            .frame(height: 10)
        }
        .padding(.vertical, 3)
    }
}

#Preview {
    VStack(spacing: 12) {
        StatBarView(statName: "HP", statValue: 45)
        StatBarView(statName: "Attack", statValue: 120)
        StatBarView(statName: "Defense", statValue: 230)
        StatBarView(statName: "Speed", statValue: 200)
        StatBarView(statName: "Sp. Def", statValue: 255)
    }
    .padding()
}
