//
//  RMModels.swift
//  RickAndMortyApp
//
//  Created by Jay Chestnut on 2/23/26.
//

import Foundation

// This matches the API response for /character
// It looks like:
// {
//   "info": { ... },
//   "results": [ ... ]
// }
struct CharacterResponse: Codable {
    var info: PageInfo
    var results: [RMCharacter]
}

// This is the "info" object in the response.
// It tells us how many pages exist and the next page URL.
struct PageInfo: Codable {
    var count: Int
    var pages: Int
    var next: String?
    var prev: String?
}

// One character from the "results" array.
// We also make it Identifiable so SwiftUI Lists work easily.
struct RMCharacter: Codable, Identifiable {
    var id: Int
    var name: String
    var status: String
    var species: String
    var type: String
    var gender: String
    var origin: RMPlace
    var location: RMPlace
    var image: String
    
}

// The API uses this for origin and location.
struct RMPlace: Codable {
    var name: String
    var url: String
}
