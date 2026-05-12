//
//  ProductDTO.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

struct ProductDTO : Decodable {
    
    var id : Int?
    var title : String?
    var description : String?
    var category : String?
    var price : Double?
    
}

extension ProductDTO {
    func toDomain() -> Product {
        Product(id: id ?? 0,
                title: title ?? "",
                description: description ?? "" ,
                category: category ?? "",
                price: price ?? 0.0
        )
    }
}
