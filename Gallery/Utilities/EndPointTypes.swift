//
//  EndPointTypes.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

enum HttpMethods: String {
    case get = "GET"
}

protocol EndPointTypes {
    var baseUrl: String { get }
    var path: String { get }
    var url: URL? { get }
    var method: HttpMethods { get }
    var headers: [String: String]? { get }
}

enum EndPointItems {
    case photos(page: Int, limit: Int)
}

// https://picsum.photos/v2/list?page=1&limit=30
extension EndPointItems: EndPointTypes {
    var baseUrl: String {
        return "https://picsum.photos/"
    }

    var path: String {
        switch self {
        case .photos:
            return "v2/list"
        }
    }

    var url: URL? {
        var components = URLComponents(string: baseUrl + path)

        switch self {
        case .photos(let page, let limit):
            components?.queryItems = [
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "limit", value: "\(limit)")
            ]
        }

        return components?.url
    }

    var method: HttpMethods {
        return .get
    }

    var headers: [String : String]? {
        return nil
    }
}
