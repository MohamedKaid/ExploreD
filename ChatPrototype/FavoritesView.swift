//
//  FavoritesView.swift
//  XploreDetroit
//
//  Created by Mohamed Kaid on 9/22/25.
//

import SwiftUI

// MARK: - Row view for a single favorite
// This is reused in the list to keep consistent styling.
fileprivate struct ItemRow: View {
    let item: CityItem
    @AppStorage(favoritesKey) private var favoritesRaw: String = ""

    // Check if this item is currently in favorites
    private var isFavorite: Bool {
        favoritesSet(from: favoritesRaw).contains(favoriteKey(for: item))
    }

    // Toggle favorite status for this item
    private func toggleFavorite() {
        var set = favoritesSet(from: favoritesRaw)
        let key = favoriteKey(for: item)
        if set.contains(key) {
            set.remove(key)   // remove from favorites
        } else {
            set.insert(key)   // add to favorites
        }
        favoritesRaw = rawString(from: set) // save back to storage
    }

    var body: some View {
        HStack(spacing: 12) {
            // Thumbnail image
            Image(item.image)
                .resizable()
                .scaledToFill()
                .frame(width: 56, height: 56)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            // Text info
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.headline)
                Text(item.address)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                Text(item.priceRange)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            Spacer()

            // Heart button
            Button(action: toggleFavorite) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.pink)
            }
            .buttonStyle(.plain)

            // Chevron arrow (for visual consistency)
            Image(systemName: "chevron.right")
                .font(.body.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(.vertical, 6)
    }
}


// MARK: - Swipe action (for quick unfavorite)
// Lets the user swipe an item to unfavorite it.
fileprivate struct FavoriteSwipe: View {
    let item: CityItem
    @AppStorage(favoritesKey) private var favoritesRaw: String = ""

    var body: some View {
        let set = favoritesSet(from: favoritesRaw)
        let key = favoriteKey(for: item)
        let isFav = set.contains(key)

        return Button {
            var next = set
            if isFav { next.remove(key) } else { next.insert(key) }
            favoritesRaw = rawString(from: next)
        } label: {
            Label(isFav ? "Unfavorite" : "Favorite",
                  systemImage: isFav ? "heart.slash" : "heart")
        }
        .tint(.pink)
    }
}


// MARK: - FavoritesView (main view, no arguments!)
public struct FavoritesView: View {
    // Read/write the global favorites string
    @AppStorage(favoritesKey) private var favoritesRaw: String = ""
    
    // To handle showing the alert when a row is tapped
    @State private var selected: (title: String, description: String)?

    // Convert the raw favorites string into a Set for filtering
    private var favSet: Set<String> { favoritesSet(from: favoritesRaw) }

    // Filter the global list down to only the items that are in favorites
    private var favoriteItems: [CityItem] {
        GlobalData.items.filter { favSet.contains(favoriteKey(for: $0)) }
    }

    public init() {}

    public var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea(.all)

                if favoriteItems.isEmpty {
                    // Empty state when no favorites are chosen
                    VStack(spacing: 12) {
                        Image(systemName: "heart")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        Text("No favorites yet")
                            .foregroundStyle(.secondary)
                        Text("Tap the heart on any item to add it here.")
                            .font(.callout)
                            .foregroundStyle(.tertiary)
                    }
                    .padding()
                } else {
                    // Show the favorites list
                    List {
                        ForEach(favoriteItems, id: \.name) { item in
                            Button {
                                // Tapping a row opens an alert with details
                                selected = (
                                    title: item.name,
                                    description: "\(item.address)\n\n\(item.desc)\n\nPrice Range: \(item.priceRange)"
                                )
                            } label: {
                                ItemRow(item: item)
                            }
                            .buttonStyle(.plain)
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                FavoriteSwipe(item: item)
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Favorites")
            // Alert that shows when a row is tapped
            .alert(selected?.title ?? "",
                   isPresented: .constant(selected != nil)) {
                Button("OK") { selected = nil }
                Button("Copy") { UIPasteboard.general.string = selected?.description }
            } message: {
                Text(selected?.description ?? "")
            }
        }
    }
}


// MARK: - Preview
#Preview {
    FavoritesView()
}
