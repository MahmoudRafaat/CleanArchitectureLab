//
//  ProductsRepository.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

class ProductsRepository : ProductsRepositoryProtocol{
    private let api : ProductsAPIDataSource
    
    init(api: ProductsAPIDataSource) {
        self.api = api
    }
    
    func getProducts() async throws -> [Product] {
        let dto = try await api.fetchProducts()
        // mapping
        return dto.products.map{ $0.toDomain() }
    }
}
