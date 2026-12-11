import Foundation

enum PhotoSide {
    case front, back
}

extension Coffee {
    func photo(_ side: PhotoSide) -> Data? {
        side == .front ? frontPhoto : backPhoto
    }

    /// Enregistre la photo (réduite à 2048 px, compressée) ; `nil` la retire.
    /// Renvoie `false` si les données ne sont pas une image lisible (la photo en place est alors conservée).
    @discardableResult
    func setPhoto(_ data: Data?, side: PhotoSide) -> Bool {
        guard let data else {
            switch side {
            case .front:
                frontPhoto = nil
                frontThumbnail = nil
            case .back:
                backPhoto = nil
            }
            return true
        }
        guard let prepared = PhotoProcessing.jpeg(from: data, maxSide: 2048, quality: 0.8) else { return false }
        switch side {
        case .front:
            frontPhoto = prepared
            frontThumbnail = PhotoProcessing.jpeg(from: prepared, maxSide: 240, quality: 0.7)
        case .back:
            backPhoto = prepared
        }
        return true
    }
}
