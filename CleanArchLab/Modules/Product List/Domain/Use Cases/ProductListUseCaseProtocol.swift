//
//  ProductListUseCaseProtocol.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

protocol ProductListUseCaseProtocol {
    func execute() async throws -> [Product]
}
