import SwiftData
import SwiftUI

/// Liste à gauche et fiche à droite sur Mac (et iPad), liste puis fiche en plein écran sur iPhone.
struct ContentView: View {
    let iCloudActive: Bool

    @Environment(\.modelContext) private var context
    @Query(sort: \Coffee.name) private var coffees: [Coffee]
    @State private var selection: Coffee?

    var body: some View {
        NavigationSplitView {
            List(coffees, selection: $selection) { coffee in
                VStack(alignment: .leading) {
                    Text(coffee.name)
                    if let roaster = coffee.roaster {
                        Text(roaster).font(.caption).foregroundStyle(.secondary)
                    }
                }
                .tag(coffee)
            }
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
            .toolbar {
                ToolbarItem {
                    Button("Ajouter", systemImage: "plus", action: addCoffee)
                        .keyboardShortcut("n", modifiers: .command)
                }
            }
        } detail: {
            if let coffee = selection {
                Text(coffee.name).font(.title)
            } else {
                ContentUnavailableView("Aucun café sélectionné", systemImage: "cup.and.saucer")
            }
        }
    }

    private func addCoffee() {
        let coffee = Coffee(name: String(localized: "Nouveau café"))
        context.insert(coffee)
        selection = coffee
    }
}

#Preview {
    ContentView(iCloudActive: true)
        .modelContainer(for: Coffee.self, inMemory: true)
}
