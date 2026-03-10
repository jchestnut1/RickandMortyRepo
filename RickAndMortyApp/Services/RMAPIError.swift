//
//  RMAPIError.swift
//  RickAndMortyApp
//
//  Created by Jay Chestnut on 2/23/26.
//


import Foundation

// Simple error types so we can show friendly messages.
enum RMAPIError: Error {
    case invalidUrl
    case requestFailed
    case invalidResponse
    case badStatusCode
    case noResults
    case decodingFailed
}

// This class is responsible for ONLY one thing:
// downloading characters from the API.
class RMAPIService {

    private let baseUrlString: String = "https://rickandmortyapi.com/api/character"
    
    // Access the API key
    // private let key = Secrets.RMAPIKey
    
    // This downloads a page of characters.
    // If "name" is not empty, it searches by name.
    func fetchCharacters(page: Int, name: String?) async throws -> CharacterResponse {

        // STEP 1: Build the URL safely using URLComponents.
        // This avoids mistakes like missing ? or &.
        guard var components: URLComponents = URLComponents(string: baseUrlString) else {
            throw RMAPIError.invalidUrl
        }

        // STEP 2: Add query parameters (page, and optional name).
        var queryItems: [URLQueryItem] = []
        
        //Step 2.1 Append this param to the query
        
        queryItems.append(URLQueryItem(name: "page", value: String(page)))
        

            // Step 2.2 If the name exists
        if let nameValue: String = name {
                // Step 2.3 if the name is empty
            if nameValue.isEmpty == false {
                queryItems.append(URLQueryItem(name: "name", value: nameValue))
            }
        }

        components.queryItems = queryItems

        // STEP 3: Create the final URL.
        guard let url: URL = components.url else {
            throw RMAPIError.invalidUrl
        }

        // STEP 4: Make the network request using URLSession.
        let dataAndResponse: (Data, URLResponse) = try await URLSession.shared.data(from: url)
        
        // Step 4.1 data = body of the response "JSON DATA"
        let data: Data = dataAndResponse.0
        // Step 4.2 response = the headers and status EX:200
        let response: URLResponse = dataAndResponse.1

        
        // STEP 5: Confirm we got a valid HTTP response with a status code.
        guard let httpResponse: HTTPURLResponse = response as? HTTPURLResponse else {
            throw RMAPIError.invalidResponse
        }

        let statusCode: Int = httpResponse.statusCode

        // 200 = success
        if statusCode == 200 {
            // good
        } else if statusCode == 404 {
            // When the API cannot find any characters for that search, it returns 404.
            throw RMAPIError.noResults
        } else {
            throw RMAPIError.badStatusCode
        }

        
        // STEP 6: Decode the JSON into our Codable structs.
        let decoder: JSONDecoder = JSONDecoder()

        do {
            let decodedResponse: CharacterResponse = try decoder.decode(CharacterResponse.self, from: data)
            return decodedResponse
        } catch {
            throw RMAPIError.decodingFailed
        }
    }
}
