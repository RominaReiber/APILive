//
//  MovieListView.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 27.08.25.
//

import SwiftUI

struct MovieListView: View {
    
    @State private var movies: [Movie] = []
    
    //Tag 4: Klassischer Compile Time Error:
    //private var number: Int = "Zahl"
    
    var body: some View {
        List {
            ForEach(movies) { movie in
                Text(movie.title)
            }
        }.task {
            do {
                movies = try await fetchMovies()
            } catch {
                print(error)
            }
          
        }
          
    }
    
    
    private func fetchMovies() async throws -> [Movie] {
        let urlString = "https://api.themoviedb.org/3/discover/movie?include_adult=false&include_video=false&language=de-DE&page=1&sort_by=popularity.desc"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        // Tag 3: URL-Request
        // Wird gefordert, den API-Key über den Header zu schicken, brauchen wir einen URLRequest
        // Der wird mit unserer URL gebaut.
        var urlRequest = URLRequest(url: url)
        // Hier müssen wir eine der http-Methoden auswählen
        // "GET", "POST", "PUT", "DELETE"
        urlRequest.httpMethod = "GET"
        // Der Header besteht aus einem Dictionary(Schlüssel: String, Wert: String)
        // Die hier eingetragenen Felder werden von der moviedb API gefordert.
        urlRequest.allHTTPHeaderFields = [
            "accept" : "application/json", // Wir wollen Daten im JSON-Format erhalten
            "Authorization" : "Bearer \(ApiKey.moviedb.rawValue)" // Unser API-Token
        ]
        
        let (data,_) = try await URLSession.shared.data(for: urlRequest)
        return try JSONDecoder().decode(MovieResult.self, from: data).results
    }
}

#Preview {
    MovieListView()
}
