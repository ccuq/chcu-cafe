import SwiftUI

/// Création d'un café : la fiche se remplit dans une feuille, et le café n'est enregistré qu'à la validation.
/// « Annuler » abandonne tout (le café n'a jamais été ajouté à la base).
struct NewCoffeeSheet: View {
    /// Appelée à la validation avec le café à enregistrer.
    let onSave: (Coffee) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var coffee = Coffee(name: "")

    private var canSave: Bool {
        !coffee.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            CoffeeDetailView(coffee: coffee, requestDelete: nil, isNew: true)
                #if os(iOS)
                .navigationBarTitleDisplayMode(.inline)
                #endif
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Annuler") { dismiss() }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Valider") {
                            onSave(coffee)
                            dismiss()
                        }
                        .disabled(!canSave)
                    }
                }
        }
        #if os(macOS)
        .frame(minWidth: 480, minHeight: 640)
        #endif
    }
}
