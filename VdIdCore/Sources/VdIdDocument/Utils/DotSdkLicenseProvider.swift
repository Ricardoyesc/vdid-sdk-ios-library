//
//  DotSdkLicenseProvider.swift
//  VdIdDocument
//

import Foundation

@MainActor
public enum DotSdkLicenseProvider {
    private static var _bytes: Data?

    /// El host-app debe llamar a esto **antes** de usar la librería.
    public static func setLicense(bytes: Data) {
        _bytes = bytes
    }

    internal static func bytes() throws -> Data {
        guard let data = _bytes else {
            throw NSError(domain: "VdIdDocument",
                          code: -20,
                          userInfo: [NSLocalizedDescriptionKey:
                                     "La licencia DOT no ha sido proporcionada."])
        }
        return data
    }
}
