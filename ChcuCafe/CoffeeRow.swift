import SwiftUI

/// Ligne de la liste : vignette du recto, nom, torréfacteur, origine, visage et étoiles.
struct CoffeeRow: View {
    let coffee: Coffee

    var body: some View {
        HStack(spacing: 12) {
            thumbnail
            VStack(alignment: .leading, spacing: 2) {
                Text(coffee.name.isEmpty ? String(localized: "Sans nom") : coffee.name)
                    .font(.headline)
                let details = [coffee.roaster, coffee.origin].compactMap { $0 }.joined(separator: " · ")
                if !details.isEmpty {
                    Text(details)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            RatingSummary(coffee: coffee)
        }
    }

    private var thumbnail: some View {
        Group {
            if let data = coffee.frontThumbnail {
                DataImage(data: data, maxSide: 240, contentMode: .fill)
            } else {
                ZStack {
                    Color.secondary.opacity(0.15)
                    Image(systemName: "cup.and.saucer")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .frame(width: 48, height: 48)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
