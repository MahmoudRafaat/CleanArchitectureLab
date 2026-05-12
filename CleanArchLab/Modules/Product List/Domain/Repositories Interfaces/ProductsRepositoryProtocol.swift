//
//  ProductsRepositoryProtocol.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

protocol ProductsRepositoryProtocol {
    func getProducts() async throws -> [Product]
}
