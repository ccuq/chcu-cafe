import SwiftUI

/// Texte d'une note exprimée en demi-étoiles : 7 donne « 3,5 », 8 donne « 4 ».
func starsText(halves: Int) -> String {
    (Double(halves) / 2).formatted(.number.precision(.fractionLength(0...1)))
}

/// Trois visages : un seul actif, un nouvel appui sur le visage actif le désélectionne.
struct AppreciationPicker: View {
    @Binding var selection: Appreciation?

    var body: some View {
        HStack(spacing: 20) {
            ForEach(Appreciation.allCases, id: \.self) { item in
                Button {
                    selection = (selection == item) ? nil : item
                } label: {
                    FaceIcon(appreciation: item, size: 40, filled: selection == item)
                        .opacity(selection == nil || selection == item ? 1 : 0.35)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(selection == item ? .isSelected : [])
            }
        }
    }
}

/// Note de ½ à 5 étoiles, par demi-étoile. `rating` est exprimé en demi-étoiles (1 à 10), nil si non noté.
/// Un appui sur la moitié gauche d'une étoile donne une demi-étoile en plus, sur la moitié droite une étoile
/// entière ; un appui sur la note active remet à « non noté ».
struct StarRating: View {
    @Binding var rating: Int?

    var body: some View {
        HStack(spacing: 6) {
            ForEach(1...5, id: \.self) { star in
                Image(systemName: symbol(for: star))
                    .font(.title2)
                    .foregroundStyle((rating ?? 0) >= 2 * star - 1 ? Color.yellow : Color.secondary)
                    .overlay {
                        HStack(spacing: 0) {
                            tapZone(value: 2 * star - 1)
                            tapZone(value: 2 * star)
                        }
                    }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("Note"))
        .accessibilityValue(rating.map { Text("\(starsText(halves: $0)) sur 5") } ?? Text("Non noté"))
        .accessibilityAdjustableAction { direction in
            let current = rating ?? 0
            switch direction {
            case .increment: rating = min(current + 1, 10)
            case .decrement: rating = current <= 1 ? nil : current - 1
            @unknown default: break
            }
        }
    }

    private func tapZone(value: Int) -> some View {
        Color.clear
            .contentShape(Rectangle())
            .onTapGesture { rating = (rating == value) ? nil : value }
    }

    private func symbol(for star: Int) -> String {
        let value = rating ?? 0
        if value >= 2 * star { return "star.fill" }
        if value == 2 * star - 1 { return "star.leadinghalf.filled" }
        return "star"
    }
}

/// Visage et note d'un café, pour les lignes de la liste.
struct RatingSummary: View {
    let coffee: Coffee

    var body: some View {
        HStack(spacing: 6) {
            if let appreciation = coffee.appreciation {
                FaceIcon(appreciation: appreciation, size: 20)
            }
            if let rating = coffee.rating {
                HStack(spacing: 1) {
                    Image(systemName: "star.fill").foregroundStyle(Color.yellow)
                    Text(starsText(halves: rating))
                }
                .font(.caption)
            }
        }
    }
}
