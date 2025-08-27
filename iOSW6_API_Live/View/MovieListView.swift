//
//  MovieListView.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 27.08.25.
//

import SwiftUI

struct MovieListView: View {
    
    @State private var movies: [Movie] = []
    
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
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        urlRequest.allHTTPHeaderFields = [
            "accept" : "application/json",
            "Authorization" : "Bearer \(ApiKey.moviedb.rawValue)"
        ]
        
        let (data,_) = try await URLSession.shared.data(for: urlRequest)
        return try JSONDecoder().decode(MovieResult.self, from: data).results
    }
}

#Preview {
    MovieListView()
}
