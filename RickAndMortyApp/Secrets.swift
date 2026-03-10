//
//  Secrets.swift
//  RickAndMortyApp
//
//  Created by Jay Chestnut on 2/23/26.
//


import Foundation

enum Secrets{
    
    static var RMAPIKey:String {
        guard let key  = Bundle.main.infoDictionary?["RM_API_KEY"] as? String else{
            fatalError("Couldnt read API key ")
        }
        return key
    }
}
