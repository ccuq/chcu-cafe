import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

/// Lecture, réduction et compression des photos, avec ImageIO (même code sur iPhone et sur Mac).
enum PhotoProcessing {
    /// Image décodée, réduite à `maxSide` pixels sur le grand côté (jamais agrandie), orientation appliquée.
    static func cgImage(from data: Data, maxSide: Int) -> CGImage? {
        guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }
        var side = maxSide
        if let props = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
           let width = props[kCGImagePropertyPixelWidth] as? Int,
           let height = props[kCGImagePropertyPixelHeight] as? Int {
            side = min(maxSide, max(width, height))
        }
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceThumbnailMaxPixelSize: side
        ]
        return CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary)
    }

    /// Image réduite à `maxSide` pixels sur le grand côté, puis compressée en JPEG.
    static func jpeg(from data: Data, maxSide: Int, quality: Double) -> Data? {
        guard let image = cgImage(from: data, maxSide: maxSide) else { return nil }
        let output = NSMutableData()
        guard let destination = CGImageDestinationCreateWithData(
            output, UTType.jpeg.identifier as CFString, 1, nil
        ) else { return nil }
        CGImageDestinationAddImage(
            destination, image,
            [kCGImageDestinationLossyCompressionQuality: quality] as CFDictionary
        )
        guard CGImageDestinationFinalize(destination) else { return nil }
        return output as Data
    }
}
