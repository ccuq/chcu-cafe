import SwiftUI

/// Filtres actifs, en haut de la liste : un appui sur une pastille retire ce filtre.
struct ActiveFiltersBar: View {
    @Binding var filter: CoffeeFilter

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 6) {
                ForEach(filter.activeValues, id: \.self) { value in
                    Button {
                        filter.remove(value)
                    } label: {
                        HStack(spacing: 4) {
                            Text(value.title)
                            Image(systemName: "xmark.circle.fill")
                        }
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.small)
                }
                Button("Tout effacer") { filter.clear() }
                    .buttonStyle(.borderless)
                    .controlSize(.small)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
        }
        .background(.bar)
    }
}

/// Choix des filtres, plusieurs valeurs possibles par critère.
struct FilterSheet: View {
    @Binding var filter: CoffeeFilter
    let origins: [String]

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Appréciation") {
                    ForEach(Appreciation.allCases, id: \.self) { item in
                        Toggle(isOn: binding(item, \.appreciations)) {
                            HStack(spacing: 10) {
                                FaceIcon(appreciation: item, size: 24)
                                Text(item.label)
                            }
                        }
                    }
                }
                Section("Torréfaction") {
                    ForEach(Roast.allCases, id: \.self) { item in
                        Toggle(isOn: binding(item, \.roasts)) { Text(item.label) }
                    }
                }
                Section("Type") {
                    ForEach(CoffeeKind.allCases, id: \.self) { item in
                        Toggle(isOn: binding(item, \.kinds)) { Text(item.label) }
                    }
                }
                Section("Décaféiné") {
                    Toggle("Décaféiné", isOn: binding(true, \.decaf))
                    Toggle("Non décaféiné", isOn: binding(false, \.decaf))
                }
                if !origins.isEmpty {
                    Section("Origine") {
                        ForEach(origins, id: \.self) { origin in
                            Toggle(origin, isOn: binding(origin, \.origins))
                        }
                    }
                }
            }
            .formStyle(.grouped)
            .navigationTitle("Filtres")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Tout effacer") { filter.clear() }
                        .disabled(!filter.isActive)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("OK") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
        #if os(macOS)
        .frame(minWidth: 380, minHeight: 520)
        #endif
    }

    /// Interrupteur lié à la présence d'une valeur dans l'un des ensembles du filtre.
    private func binding<T: Hashable>(_ value: T, _ keyPath: WritableKeyPath<CoffeeFilter, Set<T>>) -> Binding<Bool> {
        Binding(
            get: { filter[keyPath: keyPath].contains(value) },
            set: { isOn in
                if isOn {
                    filter[keyPath: keyPath].insert(value)
                } else {
                    filter[keyPath: keyPath].remove(value)
                }
            }
        )
    }
}
