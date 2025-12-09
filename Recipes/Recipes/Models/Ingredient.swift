//
//  Ingredient.swift
//  Recipes
//
//  Created by Артём Лёвин on 08-12-2025.
//

import Foundation

struct Ingredient: Codable, Identifiable, Hashable {
    let id: String
    var title: String
    var quantity: Int
    var foodQuantityType: Int
}
