//
//  AuthView.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 28.08.25.
//

import SwiftUI
import os

struct AuthView: View {
    
    @State private var username: String = ""
    @State private var password: String = ""
    
    @State private var inputError: InputError?
    @State private var showErrorAlert: Bool = false
    
    var body: some View {
        VStack {
            TextField("Username", text: $username)
            TextField("Passwort", text: $password)
            
            Button("Login") {
                do {
                    try validateInput()
                } catch let error as InputError {
                    print(error.errorDescription ?? "")
                    print(error.recoverySuggestion ?? "")
                    inputError = error
                    showErrorAlert = true
                } catch {
                    print(error)
                }
                
            }
            
            
            Button("Drücken zum Loggen") {
                let logger = Logger()
                logger.error("Hier ist ein Fehler passiert.")
                logger.debug("Information für uns als Entwickler")
                logger.warning("Hier könnte ein Fehler auftreten. Vorsicht!")
            }
        }
        .alert(isPresented: $showErrorAlert, error: inputError) { _ in
            Button("OK"){}
        } message: { error in
            Text(error.recoverySuggestion ?? "")
        }
       
    }
    
    
    
    private func validateInput() throws {
        guard !username.isEmpty else {
            throw InputError(fieldName: "Username")
        }
        guard !password.isEmpty else {
            throw InputError(fieldName: "Passwort")
        }
    }
}

#Preview {
    AuthView()
}
