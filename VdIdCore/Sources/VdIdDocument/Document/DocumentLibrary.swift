//
//  DocumentLibrary.swift
//  VdIdDocument
//
import Foundation
import UIKit
import DotDocument

@MainActor
public enum DocumentLibrary {
    private static var currentVC: DocumentAutoCaptureViewController?

    /// Devuelve un `UIViewController` listo para presentarse y comenzar la captura automática de documento.
    public static func autoCaptureViewController(
        listener: OnCaptureListener,
        configuration: DocumentConfiguration = .default
    ) throws -> UIViewController {

        try DotSdkInitializer.initializeIfNeeded(libraries: [DotDocumentLibrary()])

        let bridge     = DocumentDelegateBridge(listener: listener)
        let controller = try DocumentAutoCaptureViewController(configuration: configuration.toDot())
        controller.delegate = bridge

        currentVC = controller
        return controller
    }

    /// Continúa la detección si se detuvo temporalmente.
    public static func continueDetection() {
        currentVC?.start()
    }

    public static func stopDetection(onStopped: @escaping (String) -> Void) {
        currentVC?.stopAsync {
            currentVC = nil
            onStopped("Stopped correctly")
        }
    }
}
