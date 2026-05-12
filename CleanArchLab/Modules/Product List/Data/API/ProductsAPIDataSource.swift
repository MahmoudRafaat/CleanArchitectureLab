//
//  ProductsAPIDataSource.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

class ProductsAPIDataSource {
    private let apiClient: NetworkClientProtocol
    
    init(apiClient: NetworkClientProtocol) {
        self.apiClient = apiClient
    }
    
    func fetchProducts() async throws -> ProductResponseDTO {
        try await apiClient.request(ProductsEndpoint.getProducts)
    }
}
