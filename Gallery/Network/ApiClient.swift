//
//  ApiClient.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

class ApiClient {
    static let shared = ApiClient()
    
    func request<T: Codable>(
        modelType: T.Type,
        type: EndPointTypes
    ) async throws -> T {
        guard let url = type.url else { throw DataError.invalidUrl }
        
        var request = URLRequest(url: url)
        request.httpMethod = type.method.rawValue
        request.allHTTPHeaderFields = type.headers
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                guard 200 ... 299 ~= httpResponse.statusCode else {
                    throw  DataError.invalidResponse(statusCode: httpResponse.statusCode)
                }
            }
            
            let decode = try JSONDecoder().decode(modelType, from: data)
            return decode
        } catch {
            throw DataError.customError(error)
        }
    }
}

enum DataError: Error, LocalizedError {
    case invalidUrl
    case invalidResponse(statusCode: Int)
    case invalidData
    case customError(Error?)
    
    var errorDescription: String? {
        switch self {
        case .invalidUrl:
            return "Invalid URL"
        case .invalidResponse(let statusCode):
            return "Invalid Response Status Code: \(statusCode)"
        case .invalidData:
            return "Invalid Data"
        case .customError(let error):
            return "Unknown Erorr: \(error)"
        }
    }
}
