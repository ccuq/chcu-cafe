import SwiftUI

/// Texte d'une note exprimée en demi-étoiles : 7 donne « 3,5 », 8 donne « 4 ».
func starsText(halves: Int) -> String {
    (Double(halves) / 2).formatted(.number.precision(.fractionLength(0...1)))
}

/// Même note, toujours avec une décimale (« 4,0 », « 3,5 ») pour que la largeur du texte ne change pas.
func starsLabel(halves: Int) -> String {
    (Double(halves) / 2).formatted(.number.precision(.fractionLength(1)))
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
                        // Tout le disque est cliquable, y compris l'intérieur transparent d'un visage non sélectionné.
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(selection == item ? .isSelected : [])
            }
        }
    }
}

/// Note de ½ à 5 étoiles, par demi-étoile. `rating` est exprimé en demi-étoiles (1 à 10), nil si non noté.
/// Un appui sur la moitié gauche d'une étoile donne une demi-étoile en plus, sur la moitié droite une étoile
/// entière ; en faisant glisser le doigt (ou la souris) de gauche à droite, les étoiles se remplissent.
/// Un simple appui sur la note active remet à « non noté ».
struct StarRating: View {
    @Binding var rating: Int?

    @State private var ratingAtStart: Int?
    @State private var dragging = false

    private let starWidth: CGFloat = 30
    private let spacing: CGFloat = 4

    var body: some View {
        HStack(spacing: 12) {
            stars
            // Note en chiffres, à droite des étoiles ; toujours une décimale, donc toujours la même largeur.
            Text(starsLabel(halves: rating ?? 0))
                .monospacedDigit()
                .lineLimit(1)
                .fixedSize()
                .foregroundStyle(rating == nil ? AnyShapeStyle(.secondary) : AnyShapeStyle(HierarchicalShapeStyle.primary))
                .accessibilityHidden(true)
        }
    }

    private var stars: some View {
        HStack(spacing: spacing) {
            ForEach(1...5, id: \.self) { star in
                Image(systemName: symbol(for: star))
                    .font(.title2)
                    .foregroundStyle((rating ?? 0) >= 2 * star - 1 ? Color.yellow : Color.secondary)
                    .frame(width: starWidth)
            }
        }
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { drag in
                    if !dragging {
                        dragging = true
                        ratingAtStart = rating
                    }
                    rating = halves(at: drag.location.x)
                }
                .onEnded { drag in
                    let value = halves(at: drag.location.x)
                    let isTap = abs(drag.translation.width) < 4
                    rating = (isTap && ratingAtStart == value) ? nil : value
                    dragging = false
                }
        )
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

    /// Note, en demi-étoiles (1 à 10), correspondant à une position horizontale dans la rangée d'étoiles.
    private func halves(at x: CGFloat) -> Int {
        guard x > 0 else { return 1 }
        let cell = starWidth + spacing
        let star = min(Int(x / cell), 4)
        let inStar = x - CGFloat(star) * cell
        return inStar < starWidth / 2 ? 2 * star + 1 : 2 * star + 2
    }

    private func symbol(for star: Int) -> String {
        let value = rating ?? 0
        if value >= 2 * star { return "star.fill" }
        if value == 2 * star - 1 { return "star.leadinghalf.filled" }
        return "star"
    }
}

/// Visage et note d'un café, pour les lignes de la liste.
/// Sans appréciation ni note, un visage et une étoile grisés (« 0,0 ») tiennent la place.
/// Le texte a toujours une décimale et des chiffres de même largeur : rien ne bouge quand la note change.
/// Sur une ligne sélectionnée (fond bleu), tout passe en blanc pour rester lisible.
struct RatingSummary: View {
    let coffee: Coffee

    @Environment(\.backgroundProminence) private var backgroundProminence

    private var onAccent: Bool { backgroundProminence == .increased }
    private var placeholder: Color { onAccent ? Color.white.opacity(0.65) : Color.secondary.opacity(0.5) }

    var body: some View {
        HStack(spacing: 8) {
            Group {
                if let appreciation = coffee.appreciation {
                    FaceIcon(appreciation: appreciation, size: 20, tint: onAccent ? .white : nil)
                } else {
                    FaceIcon(appreciation: .neutral, size: 20, filled: false, tint: placeholder)
                        .accessibilityHidden(true)
                }
            }
            .frame(width: 20, height: 20)

            HStack(spacing: 2) {
                let rated = coffee.rating != nil
                Image(systemName: "star.fill")
                    .foregroundStyle(rated ? (onAccent ? Color.white : Color.yellow) : placeholder)
                Text(starsLabel(halves: coffee.rating ?? 0))
                    .monospacedDigit()
                    .lineLimit(1)
                    .fixedSize()
                    .foregroundStyle(rated ? AnyShapeStyle(HierarchicalShapeStyle.primary) : AnyShapeStyle(placeholder))
            }
            .font(.caption)
            .fixedSize()
        }
    }
}
