//
//  RecipeStep.swift
//  Recipes
//
//  Created by Иван Топоров on 29.11.2025.
//

import Foundation

struct RecipeStep: Codable, Identifiable, Hashable {
    let id: String
    var text: String
    var time: Int
    var timeType: String
    
    func timeToSeconds() -> Int {
        let mut = self.timeType == "Seconds" ? 1 : self.timeType == "Minutes" ? 60 : 3600
        
        return self.time * mut
    }
}
