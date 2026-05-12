//
//  ProductListUseCase.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

class ProductListUseCase : ProductListUseCaseProtocol {
    
    private let repository: ProductsRepositoryProtocol
    
    init(repository: ProductsRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> [Product] {
        try await repository.getProducts()
    }
}
