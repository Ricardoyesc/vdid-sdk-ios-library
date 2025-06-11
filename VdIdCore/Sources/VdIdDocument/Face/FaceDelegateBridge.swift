//
//  FaceDelegateBridge.swift
//  VdIdDocument
//

import Foundation
import DotFaceLite

final class FaceDelegateBridge: NSObject, MagnifEyeLivenessViewControllerDelegate {
    weak var listener: OnCaptureListener?

    init(listener: OnCaptureListener) { self.listener = listener }

    func magnifEyeLivenessViewController(
        _ controller: MagnifEyeLivenessViewController,
        finished result: MagnifEyeLivenessResult
    ) {
        do {
            let data = try result.bgraRawImage.jpegData()
            listener?.onCaptured(data, type: .face)
        } catch {
            listener?.onFailed(error.localizedDescription, type: .face)
        }
    }

    func magnifEyeLivenessViewController(
        _ controller: MagnifEyeLivenessViewController,
        failedWith error: Error
    ) {
        listener?.onFailed(error.localizedDescription, type: .face)
    }
}
