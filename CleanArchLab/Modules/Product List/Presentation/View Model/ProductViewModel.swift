//
//  ProductViewModel.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

// UI Model
struct ProductViewModel {
    let title : String
    let priceTxt : String
}


extension Product {
    // UI Model
    func toViewModel() -> ProductViewModel {
        ProductViewModel(title: title, priceTxt: "\(price)$")
    }
}
