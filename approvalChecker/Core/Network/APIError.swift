//
//  APIError.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 23/02/26.
//

enum APIError: Error {
    case network
    case unauthorized
    case decoding
    case unknown
}
