//
//  CatFactResponse.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 26.08.25.
//

import Foundation
// Wie Tag 1, JSON Datei CatFact liefert das Datenmodell
struct CatFactResponse: Codable {
    let currentPage: Int
    let facts: [CatFact]
    //let id: Int
    
    enum CodingKeys: String, CodingKey {
        // Die Benennung dieser API ist im Snake Case, Wörter werden mit "_" getrennt. Wir wollen aber in Swift CamelCase nutzen, daher hier die CodingKeys
        case currentPage = "current_page"
        case facts = "data"
    }
}

struct CatFact: Codable, Identifiable {
    let id: UUID = UUID()
    let fact: String
    let length: Int
}
