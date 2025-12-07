//
//  User.swift
//  Recipes
//
//  Created by Иван Топоров on 29.11.2025.
//
import Foundation

struct User: Codable, Identifiable, Hashable {
    let id: String
    var username: String
    var email: String
    var joined: TimeInterval
}
