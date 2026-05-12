//
//  ProductsEndpoint.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation


enum ProductsEndpoint: Endpoint {
    
    case getProducts
    case updateProduct
    
    var baseURL : String { "https://dummyjson.com" }
    var path : String { "/products" }
    var method : String {
        switch self {
        case .getProducts:
            return "GET"
        case .updateProduct:
            return "PUT"
        }
    }
}
