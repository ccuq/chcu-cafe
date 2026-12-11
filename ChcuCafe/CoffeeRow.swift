import SwiftUI

/// Ligne de la liste : nom, torréfacteur, origine, visage et étoiles (la vignette du recto viendra avec les photos).
struct CoffeeRow: View {
    let coffee: Coffee

    var body: some View {
        HStack {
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
}
