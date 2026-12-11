import SwiftUI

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

/// Note de 1 à 5 étoiles ; un appui sur l'étoile active remet à « non noté ».
struct StarRating: View {
    @Binding var rating: Int?

    var body: some View {
        HStack(spacing: 6) {
            ForEach(1...5, id: \.self) { value in
                Button {
                    rating = (rating == value) ? nil : value
                } label: {
                    Image(systemName: value <= (rating ?? 0) ? "star.fill" : "star")
                        .font(.title2)
                        .foregroundStyle(value <= (rating ?? 0) ? Color.yellow : Color.secondary)
                }
                .buttonStyle(.plain)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("Note"))
        .accessibilityValue(rating.map { Text("\($0) sur 5") } ?? Text("Non noté"))
    }
}

/// Visage et étoiles d'un café, pour les lignes de la liste.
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
                    Text("\(rating)")
                }
                .font(.caption)
            }
        }
    }
}
