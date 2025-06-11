//
//  DocumentDelegateBridge.swift
//  VdIdDocument
//

import Foundation
import DotDocument

final class DocumentDelegateBridge: NSObject, DocumentAutoCaptureViewControllerDelegate {
    weak var listener: OnCaptureListener?

    init(listener: OnCaptureListener) { self.listener = listener }

    func documentAutoCaptureViewController(
        _ controller: DocumentAutoCaptureViewController,
        captured result: DocumentAutoCaptureResult
    ) {
        do {
            let data = try result.bgraRawImage.jpegData()
            listener?.onCaptured(data, type: .document)
        } catch {
            listener?.onFailed(error.localizedDescription, type: .document)
        }
    }

    func documentAutoCaptureViewController(
        _ controller: DocumentAutoCaptureViewController,
        failedWith error: Error
    ) {
        listener?.onFailed(error.localizedDescription, type: .document)
    }
}
