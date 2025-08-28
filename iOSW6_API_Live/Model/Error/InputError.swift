//
//  InputError.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 28.08.25.
//

import Foundation


struct InputError: LocalizedError {
    
    let fieldName: String
    
    var errorDescription: String? {
        "Das Feld \(fieldName) enthält keinen Wert."
    }
    
    var recoverySuggestion: String? {
        "Bitte stellen Sie sicher, dass \"\(fieldName)\" ausgefüllt ist."
    }
    
}
