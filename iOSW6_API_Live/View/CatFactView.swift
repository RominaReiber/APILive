//
//  CatFactView.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 26.08.25.
//

import SwiftUI

struct CatFactView: View {
    
    @State private var facts: [CatFact] = []
    
    var body: some View {
        List {
            ForEach(facts) { fact in
                Text(fact.fact)
            }
        }
        .task {
            // Mit do try catch probieren wir, unsere Funktion getCatFacts auszuführen, Fehler werden im catch-Block behandelt.
            do {
                facts = try await getCatFacts()
            } catch let error as HTTPError {
                print(error.rawValue)
            } catch {
                print(error)
            }
            
        }
    }
    // Tag 2: API-Calls in SwiftUI
    // Mit async markieren wir, dass die Funktion asynchron ausgeführt wird.
    // throws gibt an, dass unsere Funktion einen Fehler werfen kann.
    private func getCatFacts() async throws -> [CatFact] {
        
        // URL, an die wir die Anfrage stellen wollen.
        let urlString = "https://catfact.ninja/facts"
        // Hier stellen wir sicher, dass wir eine gültige URL haben.
        // Wenn nicht, schmeißen wir einen Fehler.
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        // URLSession.shared ist ein Singleton. Alle unsere Dateien teilen sich diese URLSession
        // Die Funktion data gibt ein Tupel zurück, wir wollen hier nur die Daten haben, deswegen der Unterstrich für den 2. Wert.
        // try markiert, dass die Funktion data einen Fehler schmeißen kann. Mit await warten wir auf das Ergebnis von der asynchronen Funktion.
        let (data, _) = try await URLSession.shared.data(from: url)
        // Wir versuchen, unsere Daten in den Struct CatFactResponse zu übersetzen. Geht das schief, schmeißt die Funktion decode einen Fehler.
        let result = try JSONDecoder().decode(CatFactResponse.self, from: data)
        return result.facts
    }
}


 #Preview {
 CatFactView()
 }

