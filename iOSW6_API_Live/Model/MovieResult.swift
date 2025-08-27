//
//  MovieResult.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 27.08.25.
//

import Foundation

struct MovieResult: Codable {
    let results: [Movie]
}

struct Movie: Codable, Identifiable {
    let id: Int
    let title: String
}
