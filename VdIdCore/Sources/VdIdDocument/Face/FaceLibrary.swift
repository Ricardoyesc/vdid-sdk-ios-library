//
//  FaceLibrary.swift
//  VdIdDocument
//


import Foundation
import UIKit
import DotFaceLite

@MainActor
public enum FaceLibrary {
    private static var currentVC: MagnifEyeLivenessViewController?

    /// Devuelve un `UIViewController` listo para presentarse y empezar la captura de rostro/liveness.
    public static func livenessViewController(
        listener: OnCaptureListener,
        configuration: FaceConfiguration = .default
    ) throws -> UIViewController {

        try DotSdkInitializer.initializeIfNeeded()

        let bridge     = FaceDelegateBridge(listener: listener)
        let controller = MagnifEyeLivenessViewController(configuration: configuration.toDot())
        controller.delegate      = bridge

        currentVC = controller
        return controller
    }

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
