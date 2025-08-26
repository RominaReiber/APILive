//
//  CatFactResponse.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 26.08.25.
//

import Foundation

struct CatFactResponse: Codable {
    let currentPage: Int
    let facts: [CatFact]
    //let id: Int
    
    enum CodingKeys: String, CodingKey {
        case currentPage = "current_page"
        case facts = "data"
    }
}

struct CatFact: Codable, Identifiable {
    let id: UUID = UUID()
    let fact: String
    let length: Int
}
