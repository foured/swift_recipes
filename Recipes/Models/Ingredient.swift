//
//  Ingredient.swift
//  Recipes
//
//  Created by Иван Топоров on 29.11.2025.
//

import Foundation

struct Ingredient: Codable, Identifiable, Hashable {
    let id: String
    var title: String
    var quantity: Int
    var foodQuantityType: Int
}
