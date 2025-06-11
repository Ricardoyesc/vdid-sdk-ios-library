//
//  QualityThresholds.swift
//  VdIdDocument
//


import Foundation

public struct QualityThresholds {
    public var minConfidence: Double = 0.95
    public var minSharpness:  Double = 0.6
    public var maxHotspots:   Double = 0.6

    public init() {}
}
