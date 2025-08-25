//
//  JSONSyntax.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 25.08.25.
//

import Foundation

struct JSONSyntax: Codable {
    let string: String
    let integer: Int
    let number: Double
    let array: [String]
    let boolean: Bool
    let nilValue: String?
    let object: FirstObject
    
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
