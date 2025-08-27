//
//  DogImageView.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 26.08.25.
//

import SwiftUI

struct DogImageView: View {
    @State private var imageString = ""
    var body: some View {
        // Tag 2: Async Image kann Bilder aus dem Internet laden.
        // Da dass etwas dauern kann, ist es üblich, einen Platzhalter anzuzeigen
        AsyncImage(url: URL(string: imageString)) { image in
            image
                .resizable()
                .frame(width: 200, height: 200)
        } placeholder : {
            ProgressView()
        }
        .task {
            do {
                imageString = try await getDogImage().message
            } catch {
                print(error)
            }
        }
    }
    
    private func getDogImage() async throws -> DogImage {
        let urlString = "https://dog.ceo/api/breeds/image/random"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode(DogImage.self, from: data)
        
        return result
    }
}

#Preview {
    DogImageView()
}
