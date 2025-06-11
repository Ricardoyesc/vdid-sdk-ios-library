//
//  DotSdkInitializer.swift
//  VdIdDocument
//

import Foundation
import DotCore
import DotDocument
import DotFaceLite

enum DotSdkInitializer {
    @MainActor static func initializeIfNeeded(libraries: [DotLibrary] = [
        DotDocumentLibrary(), DotFaceLiteLibrary()
    ]) throws {
        guard !DotSdk.shared.isInitialized else { return }

        let licData = try DotSdkLicenseProvider.bytes()

        let config = DotSdkConfiguration(
            licenseBytes: licData,
            libraries: libraries
        )
        try DotSdk.shared.initialize(configuration: config)
    }

    enum InitializationError: Error { case licenseNotFound }
}
