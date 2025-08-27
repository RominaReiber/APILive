//
//  HTTPError.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 26.08.25.
//

import Foundation

// Wir können eigene Fehler definieren, um später differenzierter mit Fehlern umgehen zu können.
enum HTTPError: String,Error {
    case invalidURL = "Ungültige URL."
    case fetchFailed = "Daten laden fehlgeschlagen."
}
