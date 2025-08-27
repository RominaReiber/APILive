//
//  JSONSyntax.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 25.08.25.
//

import Foundation
// Tag 1: Beispiele für Structs, die wir anhand einer JSON-Datei erstellt haben.
// Alle Datenmodelle müssen Codable sein, damit wir aus JSON in diese Datentypen dekodieren können.
struct JSONSyntax: Codable {
    let string: String
    let integer: Int
    let number: Double
    let array: [String]
    let boolean: Bool
    let nilValue: String?
    let object: FirstObject // JSON können auch verschachtelte Objekte enthalten. Wichtig ist, dass alle Datenmodelle Codable erfüllen.
    
    // Das Enum CodingKeys erlaubt uns, Attribute aus der JSON-Datei umzubenennen.
    // Wir sagen Bescheid, dass der Schlüssel "double" auf die Eigenschaft "number" in unserem Struct passt.
    enum CodingKeys: String, CodingKey {
        case number = "double"
        case string
        case integer
        case array
        case boolean
        case nilValue
        case object
    }
}

struct FirstObject: Codable {
    let attribute: String
    let attribute2: Int
    let attribute3: [Int]
    let nestedObject: SecondObject
}

struct SecondObject: Codable {
    let nestedProperty: Int
}
