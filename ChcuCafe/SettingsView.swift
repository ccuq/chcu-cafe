import CloudKit
import SwiftData
import SwiftUI

/// Réglages : état d'iCloud et informations sur l'appli.
struct SettingsView: View {
    let iCloudActive: Bool

    @Query private var coffees: [Coffee]
    @State private var accountStatus: CKAccountStatus?

    private var accountAvailable: Bool { accountStatus == .available }

    private var accountText: String {
        switch accountStatus {
        case .none: String(localized: "Vérification…")
        case .available?: String(localized: "Connecté")
        case .noAccount?: String(localized: "Aucun compte iCloud")
        case .restricted?: String(localized: "Restreint")
        case .temporarilyUnavailable?: String(localized: "Temporairement indisponible")
        case .couldNotDetermine?: String(localized: "Indéterminé")
        @unknown default: String(localized: "Inconnu")
        }
    }

    private var syncText: String {
        iCloudActive && accountAvailable ? String(localized: "Active") : String(localized: "Indisponible")
    }

    private var helpText: String? {
        if !iCloudActive {
            return String(localized: "La synchronisation n'a pas pu démarrer : les cafés sont enregistrés uniquement sur cet appareil.")
        }
        if accountStatus != nil && !accountAvailable {
            return String(localized: "iCloud n'est pas disponible : l'appli continue en local, et la synchronisation reprendra dès que iCloud sera de nouveau accessible.")
        }
        return nil
    }

    private var versionText: String {
        let info = Bundle.main.infoDictionary
        let version = info?["CFBundleShortVersionString"] as? String ?? "?"
        let build = info?["CFBundleVersion"] as? String ?? "?"
        return "\(version) (\(build))"
    }

    var body: some View {
        Form {
            Section("Synchronisation iCloud") {
                LabeledContent("Compte iCloud") {
                    Text(accountText)
                        .foregroundStyle(accountStatus == nil || accountAvailable ? Color.secondary : Color.orange)
                }
                LabeledContent("Synchronisation") {
                    Text(syncText)
                        .foregroundStyle(iCloudActive && accountAvailable ? Color.green : Color.orange)
                }
                if let helpText {
                    Text(helpText)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            Section("À propos") {
                LabeledContent("Version") { Text(versionText) }
                LabeledContent("Cafés enregistrés") { Text("\(coffees.count)") }
            }
        }
        .formStyle(.grouped)
        .navigationTitle("Réglages")
        .task {
            accountStatus = try? await CKContainer(identifier: "iCloud.fr.chcu.chcucafe").accountStatus()
        }
    }
}

/// Réglages présentés en feuille, avec un bouton de fermeture.
struct SettingsSheet: View {
    let iCloudActive: Bool

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            SettingsView(iCloudActive: iCloudActive)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("OK") { dismiss() }
                    }
                }
        }
        #if os(macOS)
        .frame(minWidth: 420, minHeight: 360)
        #endif
    }
}
