//
//  APIEndpoint.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 23/02/26.
//

import Alamofire

enum APIEndpoint {
    case login
    case home

    var url: String {
        switch self {
        case .login:
            return "https://reqres.in/api/login"
        case .home:
            return "https://jsonplaceholder.typicode.com/posts/1"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .login: return .post
        case .home: return .get
        }
    }
}
