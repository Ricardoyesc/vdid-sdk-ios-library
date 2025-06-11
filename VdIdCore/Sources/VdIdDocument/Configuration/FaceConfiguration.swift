//
//  FaceConfiguration.swift
//  VdIdDocument
//


import Foundation
import DotFaceLite
import DotCamera
import UIKit

public struct FaceConfiguration {
    public var cameraFacing: CameraFacing           = .front
    public var previewScale: CameraPreviewScaleType = .fill
    public var videoCapture: Bool                   = false
    
    @MainActor public static let `default` = FaceConfiguration()

    func toDot() -> MagnifEyeLivenessViewController.Configuration {
        let cfg = MagnifEyeLivenessViewController.Configuration(
            isTorchEnabled: false,
            isVideoCaptureEnabled: videoCapture,
            cameraFacing: cameraFacing,
            cameraPreviewScaleType: previewScale,
        )
        return cfg
    }
}
