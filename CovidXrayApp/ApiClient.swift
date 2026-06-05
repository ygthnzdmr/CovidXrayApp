//
//  ApiClient.swift
//  CovidXrayApp
//
//  Created by Yiğithan Özdemir on 23.05.2026.
//

import Foundation
import UIKit

final class ApiClient {
    static let shared = ApiClient()
    private init() {}

    private let base = URL(string: "https://covid-xray-21835140439.europe-west1.run.app")!

    func predict(imageData: Data) async throws -> PredictResponse {
        let url = base.appendingPathComponent("predict")

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

        let fieldName = "image"
        let fileName = "xray.jpg"
        let mimeType = "image/jpeg"

        var body = Data()

        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"\(fieldName)\"; filename=\"\(fileName)\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: \(mimeType)\r\n\r\n".data(using: .utf8)!)
        body.append(imageData)
        body.append("\r\n".data(using: .utf8)!)
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)

        let (data, response) = try await URLSession.shared.upload(for: request, from: body)

        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(PredictResponse.self, from: data)
    }
}
