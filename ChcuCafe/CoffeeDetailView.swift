import SwiftData
import SwiftUI

/// Fiche d'un café : tous les champs sont modifiables à tout moment, seul le nom est obligatoire.
struct CoffeeDetailView: View {
    @Bindable var coffee: Coffee
    /// Suppression avec confirmation ; `nil` à la création (rien à supprimer encore).
    let requestDelete: (() -> Void)?
    /// Fiche en cours de création (feuille « Nouveau café »).
    var isNew = false

    @Query private var allCoffees: [Coffee]

    private var roasterSuggestions: [String] {
        Array(Set(allCoffees.compactMap(\.roaster))).sorted()
    }

    private var originSuggestions: [String] {
        Array(Set(allCoffees.compactMap(\.origin) + [String(localized: "Assemblage")])).sorted()
    }

    var body: some View {
        Form {
            Section {
                TextField("Nom", text: $coffee.name)
                SuggestionField(title: "Torréfacteur", text: optional($coffee.roaster), suggestions: roasterSuggestions)
                SuggestionField(title: "Origine", text: optional($coffee.origin), suggestions: originSuggestions)
            }

            Section("Photos") {
                HStack(alignment: .top, spacing: 16) {
                    PhotoSlot(coffee: coffee, side: .front)
                    PhotoSlot(coffee: coffee, side: .back)
                }
            }

            Section {
                Picker("Torréfaction", selection: $coffee.roast) {
                    Text("Non précisée").tag(Roast?.none)
                    ForEach(Roast.allCases, id: \.self) { Text($0.label).tag(Optional($0)) }
                }
                Picker("Type", selection: $coffee.kind) {
                    Text("Non précisé").tag(CoffeeKind?.none)
                    ForEach(CoffeeKind.allCases, id: \.self) { Text($0.label).tag(Optional($0)) }
                }
                Toggle("Décaféiné", isOn: $coffee.isDecaf)
                TextField("Intensité du paquet", value: $coffee.intensity, format: .number)
                TextField("Échelle du paquet (ex. 12)", value: $coffee.intensityScale, format: .number)
            }

            Section("Appréciation") {
                AppreciationPicker(selection: $coffee.appreciation)
                StarRating(rating: $coffee.rating)
            }

            Section("Commentaire") {
                TextEditor(text: $coffee.comment)
                    .frame(minHeight: 120)
            }

            Section {
                LabeledContent("Ajouté le") {
                    Text(coffee.createdAt.formatted(date: .abbreviated, time: .shortened))
                }
            }

            if let requestDelete {
                Section {
                    Button("Supprimer ce café", role: .destructive, action: requestDelete)
                }
            }
        }
        .formStyle(.grouped)
        .navigationTitle(title)
    }

    private var title: String {
        if !coffee.name.isEmpty { return coffee.name }
        return isNew ? String(localized: "Nouveau café") : String(localized: "Sans nom")
    }

    /// Texte facultatif : une saisie vide remet la valeur à « non renseigné ».
    private func optional(_ binding: Binding<String?>) -> Binding<String> {
        Binding(
            get: { binding.wrappedValue ?? "" },
            set: { binding.wrappedValue = $0.isEmpty ? nil : $0 }
        )
    }
}
