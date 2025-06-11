//
//  OnCaptureListener.swift
//  VdIdDocument
//

import Foundation

public protocol OnCaptureListener: AnyObject {
    /// Se llama cuando se capturó correctamente una imagen (documento o rostro).
    /// - Parameters:
    ///   - image: Datos JPEG.
    ///   - type: Tipo de captura que generó el callback.
    func onCaptured(_ image: Data, type: CaptureType)

    /// Se llama cuando ocurre un error durante la captura.
    /// - Parameters:
    ///   - message: Descripción del error.
    ///   - type: Tipo de captura que generó el callback.
    func onFailed(_ message: String, type: CaptureType)
}
