//
//  User.swift
//  Recipes
//
//  Created by Артём Лёвин on 08-12-2025.
//

import Foundation

struct User: Codable, Identifiable, Hashable {
    let id: String
    var username: String
    var email: String
    var joined: TimeInterval
}
