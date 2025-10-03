    //
    //  ContentView.swift
    //  ChatPrototype
    //
    //  Created by Mohamed Kaid on 9/15/25.
    //

    import SwiftUI

    // MARK: - Root Content
    struct ContentView: View {
        var body: some View {
            TabView {
                // HOME TAB (unchanged visually)
                HomeView()
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }
                
                // FAVORITES TAB (now the real FavoritesView that reads @AppStorage)
                // This shows items favorited across ALL categories
                FavoritesView()
                    .tabItem {
                        Label("Favorites", systemImage: "heart.fill")
                    }
            }
            .tint(.blue)
        }
    }


    // MARK: - Button Style (unchanged)
    /// Function for Buttons; just call this to keep consistent styling
    struct customButton: ButtonStyle {
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .padding()
                .foregroundColor(.white)
                .background(Color.blue)
                .cornerRadius(10)
        }
    }


    // MARK: - Home Screen
    /// Your Home screen with the 2x grid of categories.
    /// No data changes here—when "Let's go" is tapped,
    /// we route to a CategoryListView(categoryId:) so every category screen
    /// uses the same list UI and the same global data.
    struct HomeView: View {
        @State private var selectedCategory: (title: String, description: String)? = nil
        @State private var showNextScreen: Bool = false
        @State private var selectedTitle: String = ""
        
        let categories: [(title: String, icon: String, description: String)] = [
            ("Auto", "car.fill", "Detroit is famously called the “Motor City” because it’s where the modern auto industry was born."),
            ("Food", "fork.knife", "Detroit has iconic food like Coney dogs, Detroit-style pizza, and Middle Eastern cuisine."),
            ("Hotel", "building.2.fill", "From historic gems to luxury stays, Detroit offers a wide range of hotels."),
            ("History", "books.vertical.fill", "Detroit’s history is rich with music, auto, and civil rights landmarks."),
            ("Events", "party.popper.fill", "From the Auto Show to Movement Festival, Detroit is alive with events."),
            ("Music", "mic.fill", "Detroit is the birthplace of Motown and many music legends."),
            ("Tech", "iphone.circle.fill", "Save your favorite spots in Detroit to easily revisit later."),
            ("Help", "questionmark.circle.fill", "Build your own Detroit experience.")
        ]
        
        var body: some View {
            NavigationStack {
                ZStack {
                    Color.black.ignoresSafeArea(.all)
                    
                    VStack {
                        Image("Back")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 370, height: 175, alignment: .center)
                            .padding(.top)
                        
                        // 2-column grid of category tiles
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 2) {
                            ForEach(categories, id: \.title) { category in
                                Button {
                                    // Show popup with info; "Let's go" navigates below
                                    selectedCategory = (category.title, category.description)
                                } label: {
                                    ZStack {
                                        Image(systemName: category.icon)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 90, height: 70)
                                            .font(.system(size: 70))
                                            .padding()
                                            .background(Color.white)
                                            .clipShape(RoundedRectangle(cornerRadius: 20))
                                            .foregroundColor(.black)
                                            .overlay(
                                                LinearGradient(
                                                    gradient: Gradient(colors: [.clear, .black.opacity(0.8)]),
                                                    startPoint: .top, endPoint: .bottom
                                                )
                                            )
                                            .overlay(
                                                Text(category.title)
                                                    .font(.headline)
                                                    .foregroundColor(.white)
                                                    .padding(.bottom, 15),
                                                alignment: .bottom
                                            )
                                    }
                                    .frame(width: 140, height: 120)
                                    .background(Color.white.opacity(0.05))
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                }
                            }
                        }
                        .padding(.top, 2)
                    }
                    
                    // Popup
                    if let selected = selectedCategory {
                        PopupView(
                            title: selected.title,
                            description: selected.description,
                            onDismiss: { selectedCategory = nil },
                            onGo: {
                                // Save which category was chosen and navigate
                                selectedTitle = selected.title
                                showNextScreen = true
                                selectedCategory = nil
                            }
                        )
                    }
                }
                // Navigation to next screen based on the selected category
                .navigationDestination(isPresented: $showNextScreen) {
                    NextScreen(viewtype: selectedTitle)
                }
            }
        }
    }


    // MARK: - Router for Category Screens
    /// When users tap "Let's go" in the popup, we land here.
    /// IMPORTANT CHANGE: Instead of pushing unique views per category,
    /// we now use CategoryListView(categoryId:) so all categories share the same UI
    /// and the same global list (GlobalData.items).
    struct NextScreen: View {
        let viewtype: String
        
        var body: some View {
            ZStack {
                Color.black.ignoresSafeArea(.all)
                
                VStack {
                    switch viewtype {
                    case "Auto":
                        CategoryListView(categoryId: "Auto")
                    case "Food":
                        CategoryListView(categoryId: "Food")
                    case "Hotel":
                        CategoryListView(categoryId: "Hotel")
                    case "History":
                        CategoryListView(categoryId: "History")
                    case "Events":
                        CategoryListView(categoryId: "Events")
                    case "Music":
                        CategoryListView(categoryId: "Music")
                    case "Tech":
                        CategoryListView(categoryId: "Tech")
                    case "Help":
                        Help()
                    default:
                        // Fallback: show an empty list with the given categoryId
                        CategoryListView(categoryId: viewtype)
                    }
                }
            }
            .navigationTitle(viewtype)             // Show which category we're in
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
        }
    }


    // MARK: - Placeholders you already had (can keep or replace)
    struct Help: View {
        var body: some View { Text("Hello, Help!") }
    }


    // #Preview remains the same
    #Preview {
        ContentView()
    }
