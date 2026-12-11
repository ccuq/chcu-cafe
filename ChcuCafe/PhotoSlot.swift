import PhotosUI
import SwiftUI

/// Une photo de la fiche (recto ou verso) : aperçu, ajout, remplacement, retrait, plein écran.
/// Sources : appareil photo (iPhone), Photos, fichier, glisser-déposer, caméra de continuité (Mac).
struct PhotoSlot: View {
    let coffee: Coffee
    let side: PhotoSide

    @State private var showLibrary = false
    @State private var pickerItem: PhotosPickerItem?
    @State private var showFileImporter = false
    @State private var showViewer = false
    @State private var errorMessage: String?
    #if os(iOS)
    @State private var showCamera = false
    #endif

    private var title: LocalizedStringKey { side == .front ? "Recto" : "Verso" }
    private var data: Data? { coffee.photo(side) }

    var body: some View {
        VStack(spacing: 8) {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            preview
                // Format portrait : un paquet de 250 g est plus haut que large.
                .aspectRatio(3 / 4, contentMode: .fit)
                .frame(maxWidth: 160)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .dropDestination(for: Data.self) { items, _ in
                    guard let first = items.first else { return false }
                    return apply(first)
                }
                .dropDestination(for: URL.self) { urls, _ in
                    guard let url = urls.first, let first = try? Data(contentsOf: url) else { return false }
                    return apply(first)
                }
            menu
        }
        .frame(maxWidth: .infinity)
        #if os(macOS)
        // « Importer depuis l'iPhone » (caméra de continuité) : clic droit sur la photo.
        .importableFromServices(for: Data.self) { items in
            guard let first = items.first else { return false }
            return apply(first)
        }
        #endif
        .photosPicker(isPresented: $showLibrary, selection: $pickerItem, matching: .images)
        .onChange(of: pickerItem) { _, item in
            guard let item else { return }
            Task {
                if let picked = try? await item.loadTransferable(type: Data.self) {
                    apply(picked)
                } else {
                    errorMessage = String(localized: "Cette image n'a pas pu être lue.")
                }
                pickerItem = nil
            }
        }
        .fileImporter(isPresented: $showFileImporter, allowedContentTypes: [.image]) { result in
            guard case .success(let url) = result else { return }
            let scoped = url.startAccessingSecurityScopedResource()
            defer { if scoped { url.stopAccessingSecurityScopedResource() } }
            if let fileData = try? Data(contentsOf: url) {
                apply(fileData)
            } else {
                errorMessage = String(localized: "Cette image n'a pas pu être lue.")
            }
        }
        #if os(iOS)
        .fullScreenCover(isPresented: $showCamera) {
            CameraPicker { apply($0) }
                .ignoresSafeArea()
        }
        .fullScreenCover(isPresented: $showViewer) { viewer }
        #else
        .sheet(isPresented: $showViewer) { viewer }
        #endif
        .alert(
            "Photo impossible",
            isPresented: Binding(
                get: { errorMessage != nil },
                set: { if !$0 { errorMessage = nil } }
            )
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorMessage ?? "")
        }
    }

    @ViewBuilder
    private var preview: some View {
        if let data {
            DataImage(data: data, maxSide: 700, contentMode: .fill)
                .clipped()
                .contentShape(Rectangle())
                .onTapGesture { showViewer = true }
                .accessibilityLabel(Text(title))
                .accessibilityAddTraits(.isButton)
        } else {
            ZStack {
                RoundedRectangle(cornerRadius: 10).fill(.quaternary)
                Image(systemName: "photo")
                    .font(.title)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var menu: some View {
        Menu {
            #if os(iOS)
            if CameraPicker.isAvailable {
                Button("Prendre une photo", systemImage: "camera") { showCamera = true }
            }
            #endif
            Button("Choisir dans Photos", systemImage: "photo.on.rectangle") { showLibrary = true }
            Button("Choisir un fichier…", systemImage: "folder") { showFileImporter = true }
            if data != nil {
                Divider()
                Button("Retirer la photo", systemImage: "trash", role: .destructive) {
                    coffee.setPhoto(nil, side: side)
                }
            }
        } label: {
            Label(data == nil ? "Ajouter" : "Modifier", systemImage: "camera")
        }
        .menuStyle(.borderlessButton)
        .fixedSize()
    }

    @ViewBuilder
    private var viewer: some View {
        if let data {
            PhotoViewer(data: data, title: title)
        }
    }

    @discardableResult
    private func apply(_ newData: Data) -> Bool {
        if coffee.setPhoto(newData, side: side) { return true }
        errorMessage = String(localized: "Cette image n'a pas pu être lue.")
        return false
    }
}
