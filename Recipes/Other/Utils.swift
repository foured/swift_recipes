//
//  Utils.swift
//  Recipes
//
//  Created by Иван Топоров on 29.11.2025.
//

import Foundation
import FirebaseFirestore

class Utils {
    static let db = Firestore.firestore()
    
    static func getUserById(users: [User], userId: String) -> User? {
        return users.first(where: { $0.id == userId })
    }
    
    static let foodQuantityType: [String] = [
        "Grams",
        "Kilograms",
        "Milliliters",
        "Liters",
        "Pieces",
        "Teaspoon",
        "Tablespoon"
    ]
}
