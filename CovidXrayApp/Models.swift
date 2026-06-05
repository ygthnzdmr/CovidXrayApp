//
//  Models.swift
//  CovidXrayApp
//
//  Created by Yiğithan Özdemir on 23.05.2026.
//

import Foundation

struct PredictResponse: Codable {
    let label: String
    let confidence: Double
    let additionalInfo: String?
}
