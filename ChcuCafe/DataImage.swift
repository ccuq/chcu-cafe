import SwiftUI

/// Affiche une image à partir de ses données, décodée à la taille demandée.
struct DataImage: View {
    let data: Data
    var maxSide: Int = 800
    var contentMode: ContentMode = .fit

    @State private var image: CGImage?

    var body: some View {
        Group {
            if let image {
                Image(decorative: image, scale: 1)
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
            } else {
                Color.clear
            }
        }
        .task(id: data) {
            image = PhotoProcessing.cgImage(from: data, maxSide: maxSide)
        }
    }
}
