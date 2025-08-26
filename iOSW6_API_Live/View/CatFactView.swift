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
            do {
                facts = try await getCatFacts()
            } catch let error as HTTPError {
                print(error.rawValue)
            } catch {
                print(error)
            }
            
        }
    }
    
    private func getCatFacts() async throws -> [CatFact] {
        let urlString = "https://catfact.ninja/facts"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode(CatFactResponse.self, from: data)
        return result.facts
    }
}

#Preview {
    CatFactView()
}
