//
//  Error+Connectivity.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

extension Error {
    var isConnectivityError: Bool {
        let urlError: URLError?
        if case .customError(let underlying)? = self as? DataError {
            urlError = underlying as? URLError
        } else {
            urlError = self as? URLError
        }

        guard let code = urlError?.code else { return false }
        return Constants.connectivityCodes.contains(code)
    }
}

private enum Constants {
    static let connectivityCodes: Set<URLError.Code> = [
        .notConnectedToInternet,
        .networkConnectionLost,
        .timedOut,
        .cannotFindHost,
        .cannotConnectToHost,
        .dataNotAllowed,
        .internationalRoamingOff
    ]
}
