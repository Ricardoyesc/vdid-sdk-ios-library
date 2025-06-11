//
//  DocumentConfiguration.swift
//  VdIdDocument
//


import Foundation
import DotDocument
import DotCamera
import DotCore

public struct DocumentConfiguration {

    public struct QualityThresholds {
        public var confidenceLow  : WrappedDouble = WrappedDouble(value: 0.95)
        public var sharpnessLow   : WrappedDouble = WrappedDouble(value: 0.6)
        public var hotspotsHigh   : WrappedDouble = WrappedDouble(value: 0.6)

        public var sizeSmall      : WrappedDouble = WrappedDouble(value: 0.43)
        public var brightnessLow  : WrappedDouble = WrappedDouble(value: 0.25)
        public var brightnessHigh : WrappedDouble = WrappedDouble(value: 0.90)

        public init() {}
    }


    public var cameraFacing: CameraFacing           = .back
    public var torchEnabled: Bool                   = false
    public var previewScale: CameraPreviewScaleType = .fill
    public var validation: ValidationMode           = .strict
    public var placeholder: PlaceholderType         = .cornersOnly
    public var quality: QualityThresholds           = .init()
    public var mrz: MrzValidation                   = .none

    @MainActor public static let `default` = DocumentConfiguration()

    /// Convierte este wrapper a la configuración propia de DotDocument
    func toDot() throws -> DocumentAutoCaptureViewController.Configuration {
        
        let qualityAttribute = try DocumentAutoCaptureViewController.Configuration.QualityAttributeThresholdPresets.standard
            .minConfidence(quality.confidenceLow)
            .minSharpness(quality.sharpnessLow)
            .maxHotspotsScore(quality.hotspotsHigh)
            .build()
        
        var config = DocumentAutoCaptureViewController.Configuration(
            qualityAttributeThresholds: qualityAttribute,
            validationMode: validation,
            mrzValidation: mrz,
            isTorchEnabled: torchEnabled,
            isVideoCaptureEnabled: false,
            cameraFacing: cameraFacing,
            cameraPreviewScaleType: previewScale,
            placeholderType: placeholder
        )
        
        return config
    }
}
