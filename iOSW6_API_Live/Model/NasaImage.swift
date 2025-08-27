//
//  NasaImage.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 27.08.25.
//

import Foundation

struct NasaImage: Codable, Identifiable {
    let id: UUID = UUID()
    let date: String
    let explanation: String
    let hdurl: String
    let mediaType: String
    let serviceVersion: String
    let title: String
    let url: String
    let copyright: String?
    
    enum CodingKeys: String, CodingKey {
        case date
        case explanation
        case hdurl
        case mediaType = "media_type"
        case serviceVersion = "service_version"
        case title
        case url
        case copyright
    }
}
