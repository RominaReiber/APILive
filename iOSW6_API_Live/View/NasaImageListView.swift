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
    
    private func fetchImages() async throws -> [NasaImage] {
        let urlString = "https://api.nasa.gov/planetary/apod?api_key=\(ApiKey.nasa.rawValue)&count=5"
        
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
