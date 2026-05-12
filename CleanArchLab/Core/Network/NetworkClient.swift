//
//  NetworkClient.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

class NetworkClient : NetworkClientProtocol {
    func request<T>(_ endpoint: Endpoint) async throws -> T where T : Decodable {
        let url = URL(string: endpoint.baseURL + endpoint.path)
        guard let url = url else {
            throw URLError(.badURL)
        }
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.uppercased()
        
        let (data, _) = try await URLSession.shared.data(for: request)
        return try JSONDecoder().decode(T.self, from: data)
    }
}
