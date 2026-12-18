//
//  File.swift
//  Networking
//
//  Created by Ikmal Azman on 18/12/2026.
//

import Foundation

public enum APIError: Error {
    case invalidURL
    case invalidResponse
    case httpStatus(Int)
    case decoding(Error)
}
