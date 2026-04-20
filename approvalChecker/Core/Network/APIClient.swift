//
//  APIClient.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 23/02/26.
//

import Alamofire

final class APIClient {

    static let shared = APIClient()

    func request<T: Decodable>(
        endpoint: APIEndpoint,
        parameters: Parameters? = nil,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        AF.request(
            endpoint.url,
            method: endpoint.method,
            parameters: parameters,
            encoding: JSONEncoding.default
        )
        .validate()
        .responseDecodable(of: T.self) { response in
            switch response.result {
            case .success(let value):
                completion(.success(value))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
