//
//  CaptureUtils.swift
//  VdIdDocument
//


import Foundation
import DotCore

public enum CaptureUtils {
    public static func applicationId() -> String { Bundle.main.bundleIdentifier ?? "unknown.app.id" }

    public static func stateDetection() -> Bool { DotSdk.shared.isInitialized }

    public static func imageToBase64(_ data: Data) -> String {
        data.base64EncodedString(options: .endLineWithLineFeed)
    }
}
