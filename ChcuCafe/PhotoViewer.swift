import SwiftUI

/// Photo en plein écran : zoom au pincement, déplacement quand elle est agrandie, double appui pour revenir.
struct PhotoViewer: View {
    let data: Data
    let title: LocalizedStringKey

    @Environment(\.dismiss) private var dismiss
    @State private var scale: CGFloat = 1
    @State private var baseScale: CGFloat = 1
    @State private var offset: CGSize = .zero
    @State private var baseOffset: CGSize = .zero

    var body: some View {
        NavigationStack {
            DataImage(data: data, maxSide: 2048)
                .scaleEffect(scale)
                .offset(offset)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.black.ignoresSafeArea())
                .contentShape(Rectangle())
                .simultaneousGesture(magnify)
                .simultaneousGesture(drag)
                .onTapGesture(count: 2, perform: reset)
                .navigationTitle(title)
                #if os(iOS)
                .navigationBarTitleDisplayMode(.inline)
                #endif
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Fermer") { dismiss() }
                    }
                }
        }
        .preferredColorScheme(.dark)
        #if os(macOS)
        .frame(minWidth: 640, minHeight: 520)
        #endif
    }

    private var magnify: some Gesture {
        MagnifyGesture()
            .onChanged { value in
                scale = min(max(baseScale * value.magnification, 1), 6)
            }
            .onEnded { _ in
                baseScale = scale
                if scale == 1 { resetOffset() }
            }
    }

    private var drag: some Gesture {
        DragGesture()
            .onChanged { value in
                guard scale > 1 else { return }
                offset = CGSize(
                    width: baseOffset.width + value.translation.width,
                    height: baseOffset.height + value.translation.height
                )
            }
            .onEnded { _ in baseOffset = offset }
    }

    private func reset() {
        withAnimation {
            scale = 1
            baseScale = 1
            resetOffset()
        }
    }

    private func resetOffset() {
        offset = .zero
        baseOffset = .zero
    }
}
