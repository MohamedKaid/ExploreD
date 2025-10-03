//
//  CategoryListView.swift
//  XploreDetroit
//
//  Created by Mohamed Kaid on 9/24/25.
//

import SwiftUI

// MARK: - Reusable Row for displaying an item
// This row is used inside the list. It shows the image, name, address, price,
// plus the heart button for favorites.
fileprivate struct ItemRow: View {
    let item: CityItem
    @AppStorage(favoritesKey) private var favoritesRaw: String = "" // persisted favorites

    // Check if this item is currently in favorites
    private var isFavorite: Bool {
        favoritesSet(from: favoritesRaw).contains(favoriteKey(for: item))
    }

    // Toggle favorite on/off (writes back to @AppStorage)
    private func toggleFavorite() {
        var set = favoritesSet(from: favoritesRaw)
        let key = favoriteKey(for: item)
        if set.contains(key) {
            set.remove(key)   // remove if already favorited
        } else {
            set.insert(key)   // add if not favorited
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

            // Text info (name, address, price)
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
                    .accessibilityLabel(isFavorite ? "Remove from favorites" : "Add to favorites")
            }
            .buttonStyle(.plain)

            // Chevron arrow (visual affordance)
            Image(systemName: "chevron.right")
                .font(.body.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(.vertical, 6)
    }
}


// MARK: - Swipe Action (right swipe to favorite/unfavorite)
// This allows users to swipe an item row and favorite/unfavorite it quickly.
fileprivate struct FavoriteSwipe: View {
    let item: CityItem
    @AppStorage(favoritesKey) private var favoritesRaw: String = ""

    var body: some View {
        // Current favorites set + compute this row's key
        let set = favoritesSet(from: favoritesRaw)
        let key = favoriteKey(for: item)
        let isFav = set.contains(key)

        return Button {
            var next = set
            if isFav {
                next.remove(key)
            } else {
                next.insert(key)
            }
            favoritesRaw = rawString(from: next)
        } label: {
            Label(isFav ? "Unfavorite" : "Favorite",
                  systemImage: isFav ? "heart.slash" : "heart")
        }
        .tint(.pink)
    }
}


// MARK: - Category List View
/// Main list view for a category (Auto, Food, etc.).
/// It filters the global `GlobalData.items` by the categoryId you pass in.
public struct CategoryListView: View {
    public let categoryId: String                 // Which category to show
    @State private var selected: (title: String, description: String)?

    // Filtered items for this category only
    private var items: [CityItem] {
        GlobalData.items.filter { $0.categoryId == categoryId }
    }

    // Init so you can call: CategoryListView(categoryId: "Auto")
    public init(categoryId: String) {
        self.categoryId = categoryId
    }

    public var body: some View {
        ZStack {
            Color.black.ignoresSafeArea(.all)

            List {
                ForEach(items, id: \.name) { item in
                    Button {
                        // Save selected item to show in alert
                        selected = (
                            title: item.name,
                            description: "\(item.address)\n\n\(item.desc)\n\nPrice Range: \(item.priceRange)"
                        )
                    } label: {
                        ItemRow(item: item) // Reusable row
                    }
                    .buttonStyle(.plain)
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        FavoriteSwipe(item: item)
                    }
                }
            }
            .listStyle(.insetGrouped)
        }
        .navigationTitle(categoryId) // Title shows "Auto", "Food", etc.
        .alert(selected?.title ?? "",
               isPresented: .constant(selected != nil)) {
            Button("OK") { selected = nil }
            Button("Copy") { UIPasteboard.general.string = selected?.description }
        } message: {
            Text(selected?.description ?? "")
        }
    }
}


// MARK: - Preview
#Preview {
    NavigationStack {
        // For preview: make sure GlobalData.items has some mock data.
        CategoryListView(categoryId: "Auto")
    }
}
