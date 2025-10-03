//
//  FavoritesStore.swift
//  XploreDetroit
//
//  Created by Mohamed Kaid on 9/23/25.
//

import SwiftUI

// MARK: - Shared Favorites Storage
// Global key used in @AppStorage
let favoritesKey = "favoriteItemKeys"

// Use a safe list separator that won't conflict inside keys
private let favoritesListSeparator = "|||"

// Build a unique key for each item ("Auto|Detroit Auto Show")
func favoriteKey(for item: CityItem) -> String {
    "\(item.categoryId)|\(item.name)"
}

// Convert raw string to a Set of keys
func favoritesSet(from raw: String) -> Set<String> {
    let parts = raw.components(separatedBy: favoritesListSeparator)
    return Set(parts.filter { !$0.isEmpty })
}

// Convert Set of keys back to a single string
func rawString(from set: Set<String>) -> String {
    set.sorted().joined(separator: favoritesListSeparator)
}
