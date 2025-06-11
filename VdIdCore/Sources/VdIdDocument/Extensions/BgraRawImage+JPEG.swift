//
//  BgraRawImage+JPEG.swift
//  VdIdDocument
//


import Foundation
import CoreGraphics
import DotCore
import UIKit

public extension BgraRawImage {

    /// Convierte la imagen BGRA a `Data` en formato JPEG.
    ///
    /// - Parameter compressionQuality: 0 … 1 (por defecto 0.9).
    /// - Throws: `NSError` si la compresión falla o UIKit no está disponible.
    /// - Returns: `Data` JPEG.
    func jpegData(compressionQuality: CGFloat = 0.9) throws -> Data {
        let cgImage: CGImage = CGImageFactory.create(bgraRawImage: self)

        let uiImage  = UIImage(cgImage: cgImage)
        guard let data = uiImage.jpegData(compressionQuality: compressionQuality) else {
            throw NSError(domain: "VdIdDocument",
                          code: -2,
                          userInfo: [NSLocalizedDescriptionKey:
                                     "No se pudo codificar JPEG desde UIImage"])
        }
        return data
    }
}
