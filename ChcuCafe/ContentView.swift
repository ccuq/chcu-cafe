import SwiftData
import SwiftUI

/// Liste à gauche et fiche à droite sur Mac, liste puis fiche en plein écran sur iPhone.
struct ContentView: View {
    let iCloudActive: Bool

    @Environment(\.modelContext) private var context
    @Query(sort: \Coffee.name) private var coffees: [Coffee]
    @State private var selection: Coffee?
    @State private var coffeeToDelete: Coffee?

    /// Café sélectionné s'il existe toujours : un café supprimé depuis un autre appareil (iCloud)
    /// disparaît de la liste, et la fiche ne doit plus l'afficher.
    private var selectedCoffee: Coffee? {
        guard let selection else { return nil }
        return coffees.first { $0.persistentModelID == selection.persistentModelID }
    }

    var body: some View {
        NavigationSplitView {
            List(coffees, selection: $selection) { coffee in
                CoffeeRow(coffee: coffee)
                    .tag(coffee)
                    .swipeActions(edge: .trailing) {
                        Button("Supprimer", role: .destructive) { coffeeToDelete = coffee }
                    }
            }
            #if os(macOS)
            .onDeleteCommand {
                if let selection { coffeeToDelete = selection }
            }
            #endif
            .overlay {
                if coffees.isEmpty {
                    ContentUnavailableView(
                        "Aucun café",
                        systemImage: "cup.and.saucer",
                        description: Text("Ajoutez un café avec le bouton +.")
                    )
                }
            }
            .navigationTitle("Cafés")
        } detail: {
            if let coffee = selectedCoffee {
                CoffeeDetailView(coffee: coffee) { coffeeToDelete = coffee }
            } else {
                ContentUnavailableView("Aucun café sélectionné", systemImage: "cup.and.saucer")
            }
        }
        // Barre d'outils posée sur l'ensemble de la fenêtre, pour que le + reste visible sur Mac.
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Ajouter", systemImage: "plus", action: addCoffee)
                    .keyboardShortcut("n", modifiers: .command)
            }
        }
        .onChange(of: coffees.count) {
            // Oublie la sélection d'un café qui a disparu.
            if selection != nil, selectedCoffee == nil { selection = nil }
            if let pending = coffeeToDelete,
               !coffees.contains(where: { $0.persistentModelID == pending.persistentModelID }) {
                coffeeToDelete = nil
            }
        }
        .confirmationDialog(
            "Supprimer ce café ?",
            isPresented: Binding(
                get: { coffeeToDelete != nil },
                set: { if !$0 { coffeeToDelete = nil } }
            ),
            titleVisibility: .visible,
            presenting: coffeeToDelete
        ) { coffee in
            Button("Supprimer", role: .destructive) { delete(coffee) }
        } message: { coffee in
            Text("« \(coffee.name) » sera supprimé sur tous vos appareils.")
        }
    }

    private func addCoffee() {
        let coffee = Coffee(name: String(localized: "Nouveau café"))
        context.insert(coffee)
        selection = coffee
    }

    private func delete(_ coffee: Coffee) {
        if selection == coffee { selection = nil }
        context.delete(coffee)
        coffeeToDelete = nil
    }
}

#Preview {
    ContentView(iCloudActive: true)
        .modelContainer(for: Coffee.self, inMemory: true)
}
