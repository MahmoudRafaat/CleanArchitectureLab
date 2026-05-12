//
//  Endpoint.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

protocol Endpoint {
    var baseURL : String { get }
    var path : String { get }
    var method : String { get }
}
