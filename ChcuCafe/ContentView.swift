import SwiftData
import SwiftUI

/// Liste à gauche et fiche à droite sur Mac, liste puis fiche en plein écran sur iPhone.
struct ContentView: View {
    let iCloudActive: Bool

    @Environment(\.modelContext) private var context
    @Query private var coffees: [Coffee]
    /// Dernier tri choisi, conservé d'un lancement à l'autre.
    @AppStorage("sortOption") private var sortOption = SortOption.name
    @State private var filter = CoffeeFilter()
    @State private var selection: Coffee?
    @State private var coffeeToDelete: Coffee?
    @State private var showFilters = false
    @State private var showSettings = false
    @State private var showNewCoffee = false

    private var displayedCoffees: [Coffee] {
        sortOption.sorted(coffees.filter(filter.matches))
    }

    private var originValues: [String] {
        Array(Set(coffees.compactMap(\.origin))).sorted()
    }

    /// Café sélectionné s'il existe toujours : un café supprimé depuis un autre appareil (iCloud)
    /// disparaît de la liste, et la fiche ne doit plus l'afficher.
    private var selectedCoffee: Coffee? {
        guard let selection else { return nil }
        return coffees.first { $0.persistentModelID == selection.persistentModelID }
    }

    /// Réglages, tri, filtres et ajout.
    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .navigation) {
            Button("Réglages", systemImage: "gearshape") { showSettings = true }
        }
        ToolbarItemGroup(placement: .primaryAction) {
            Menu {
                Picker("Tri", selection: $sortOption) {
                    ForEach(SortOption.allCases) { option in
                        Text(option.label).tag(option)
                    }
                }
                .pickerStyle(.inline)
            } label: {
                Label("Trier", systemImage: "arrow.up.arrow.down")
            }
            Button(
                "Filtres",
                systemImage: filter.isActive
                    ? "line.3.horizontal.decrease.circle.fill"
                    : "line.3.horizontal.decrease.circle"
            ) { showFilters = true }
            Button("Ajouter", systemImage: "plus") { showNewCoffee = true }
                .keyboardShortcut("n", modifiers: .command)
        }
    }

    var body: some View {
        NavigationSplitView {
            List(displayedCoffees, selection: $selection) { coffee in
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
                } else if displayedCoffees.isEmpty {
                    ContentUnavailableView {
                        Label("Aucun résultat", systemImage: "line.3.horizontal.decrease.circle")
                    } description: {
                        Text("Aucun café ne correspond aux filtres.")
                    } actions: {
                        Button("Effacer les filtres") { filter.clear() }
                    }
                }
            }
            .safeAreaInset(edge: .top, spacing: 0) {
                if filter.isActive {
                    ActiveFiltersBar(filter: $filter)
                }
            }
            .navigationTitle("Cafés")
            #if os(iOS)
            // Sur iPhone, les boutons doivent être rattachés à la liste (la barre d'outils de la fenêtre n'y apparaît pas).
            .toolbar { toolbarContent }
            #endif
        } detail: {
            if let coffee = selectedCoffee {
                CoffeeDetailView(coffee: coffee) { coffeeToDelete = coffee }
            } else {
                ContentUnavailableView("Aucun café sélectionné", systemImage: "cup.and.saucer")
            }
        }
        #if os(macOS)
        // Sur Mac, la barre d'outils posée sur la fenêtre entière garde les boutons visibles.
        .toolbar { toolbarContent }
        #endif
        .sheet(isPresented: $showFilters) {
            FilterSheet(filter: $filter, origins: originValues)
        }
        .sheet(isPresented: $showNewCoffee) {
            NewCoffeeSheet { coffee in
                context.insert(coffee)
                selection = coffee
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsSheet(iCloudActive: iCloudActive)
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
