//
//  NasaImageListView.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 27.08.25.
//

import SwiftUI

struct NasaImageListView: View {
    
    @State private var nasaImages: [NasaImage] = []
    
    var body: some View {
        ScrollView {
            Button("Daten Laden") {
                Task {
                    do {
                        nasaImages = try await fetchImages()
                    } catch let error as HTTPError {
                        print(error.rawValue)
                    } catch {
                        print(error.localizedDescription)
                    }
                    
                }
                
            }
            ForEach(nasaImages) { nasaImage in
                AsyncImage(url: URL(string:nasaImage.url)) { image in
                    image
                        .resizable()
                        .frame(width: 200, height: 200)
                } placeholder: {
                    ProgressView()
                }
            }
        }/*.onAppear {
            Task {
                fetchImages()
            }
        }
        .task {
            fetchImages()
        }
          */
    }
    // Tag 3: API-Calls mit Authentifizierung
    private func fetchImages() async throws -> [NasaImage] {
        // Hier wird verlangt, den API-Key als Parameter mitzugeben.
        // Parameter werden mit "?" an den Endpunkt angehängt.
        // Die Datei API-Key.swift wird durch die Datei .gitignore nicht in Git getrackt, ist somit nur in meiner lokalen Version des Repos zu finden.
        let urlString = "https://api.nasa.gov/planetary/apod?api_key=\(ApiKey.nasa.rawValue)&count=5"
        // Ansonsten alles wie an Tag 2
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode([NasaImage].self, from: data)
        
        return result
    }
    
    
}

#Preview {
    NasaImageListView()
}
