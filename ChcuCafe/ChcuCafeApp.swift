import SwiftData
import SwiftUI

@main
struct ChcuCafeApp: App {
    /// Conteneur SwiftData synchronisé par CloudKit (base privée iCloud) ;
    /// si iCloud est inutilisable, repli sur un stockage local seul.
    private let container: ModelContainer
    private let iCloudActive: Bool

    init() {
        let schema = Schema([Coffee.self])
        do {
            let config = ModelConfiguration(
                schema: schema,
                cloudKitDatabase: .private("iCloud.fr.chcu.chcucafe")
            )
            container = try ModelContainer(for: schema, configurations: config)
            iCloudActive = true
        } catch {
            do {
                let config = ModelConfiguration(schema: schema, cloudKitDatabase: .none)
                container = try ModelContainer(for: schema, configurations: config)
                iCloudActive = false
            } catch {
                fatalError("Impossible d'ouvrir la base de données : \(error)")
            }
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView(iCloudActive: iCloudActive)
        }
        .modelContainer(container)
    }
}
