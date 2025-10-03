////
////  Untitled.swift
////  ChatPrototype
////
////  Created by Blair Grant on 9/21/25.
////
//
//import SwiftUI
//
//struct ListView: View {
//    let categoryTitle: String
//    let items: [(name: String, image: String, address: String)]
//
//    var body: some View {
//        ZStack {
//            Color.black.ignoresSafeArea()
//            VStack(spacing: 0) {
//                Image("Back")
//                    .resizable()
//                    .scaledToFit()
//                    .frame(height: 120)
//                    .padding(.vertical, 20)
//
//                List {
//                    ForEach(items, id: \.name) { item in
//                        HStack(spacing: 12) {
//                            Image(item.image)
//                                .resizable()
//                                .scaledToFill()
//                                .frame(width: 80, height: 80)
//                                .clipped()
//                                .cornerRadius(12)
//
//                            VStack(alignment: .leading, spacing: 4) {
//                                Text(item.name)
//                                    .font(.headline)
//                                    .foregroundColor(.white)
//
//                                Label(item.address, systemImage: "mappin.and.ellipse")
//                                    .font(.caption)
//                                    .foregroundColor(.white.opacity(0.8))
//                            }
//
//                            Spacer()
//                        }
//                        .padding(.vertical, 6)
//                        .listRowBackground(Color.white.opacity(0.05))
//                    }
//                }
//                .listStyle(.plain)
//                .scrollContentBackground(.hidden)
//                .background(Color.clear)
//            }
//        }
//        .navigationTitle(categoryTitle)
//      //  .navigationBarTitleDisplayMode(.inline)
//    }
//}
//
//
//
//
//
//
//
//struct AutoListScreen: View {
//    var body: some View {
//        ListView(
//            categoryTitle: "Auto",
//            items: [
//                (name: "DETROIT AUTO SHOW", image: "detroitautoshowtlogo", address: "Huntington Place                                    One Washington Blvd.                              Detroit, MI  48226"),
//                (name: "AUTORAMA", image: "Autorama_Logo", address: "Huntington Place                                                One Washington Blvd.                              Detroit, MI  48226"),
//                (name: "WOODWARD DREAM CRUISE", image: "detroitautoshowtlogo", address: "AUTO ADDRESS 3")
//            ]
//        )
//    }
//}
//
//struct FoodListScreen: View {
//    var body: some View {
//        ListView(
//            categoryTitle: "Food",
//            items: [
//                (name: "SWEET POTATO SENSATIONS", image: "food1", address: "17337 Lahser Rd, Detroit, MI 48219"),
//                ///(name: "CONEY ISLAND", image: "food2", address: "FOOD ADDRESS 2"),
//                (name: "EASTERN MARKET", image: "food3", address: "2810 Russell St, Detroit, MI 48207"),
//                (name: "FIXINGS", image: "food4", address: "1435 Randolph Street, Detroit, MI 48226")
//            ]
//        )
//    }
//}
//
//struct HotelListScreen: View {
//    var body: some View {
//        ListView(
//            categoryTitle: "Hotel",
//            items: [
//                (name: "THE GODFREY", image: "hotel1", address: "1401 Michigan Ave, Detroit, MI 48216"),
//                (name: "ST. REGIS", image: "hotel2", address: "3071 W Grand Blvd, Detroit, MI 48202"),
//                (name: "HOTEL PLACE 3", image: "hotel3", address: "HOTEL ADDRESS 3")
//            ]
//        )
//    }
//}
//
//struct HistoryListScreen: View {
//    var body: some View {
//        ListView(
//            categoryTitle: "History",
//            items: [
//                (name: "J DILLA HOME", image: "history1", address: "HISTORY ADDRESS 1"),
//                (name: "WGPR RADIO MUSEUM", image: "history2", address: "3146 E Jefferson Ave, Detroit, MI 48207"),
//                (name: "FIRST CONGRESSIONAL CHURCH OF DETROIT UNDERGROUND RAILROAD MUSEUM", image: "history3", address: "33 E Forest Ave, Detroit, MI 48201"),
//                (name: "THE AVENUE OF FASHION", image: "history4", address: "HISTORY ADDRESS 4")
//            ]
//        )
//    }
//}
//
//struct EventsListScreen: View {
//    var body: some View {
//        ListView(
//            categoryTitle: "Events",
//            items: [
//                (name: "DALLY IN THE ALLEY", image: "events1", address: "Cass Corridor district"),
//                //(name: "WINTER BLAST", image: "events2", address: "EVENT ADDRESS 2"),this moved to Royal Oak
//                (name: "THE AFRICAN WORLD FESTIVAL", image: "events3", address: "Hart Plaza")
//            ]
//        )
//    }
//}
//
//struct MusicListScreen: View {
//    var body: some View {
//        ListView(
//            categoryTitle: "Music",
//            items: [
//                (name: "CADIEUX STUDIO", image: "music1", address: "4925 Cadieux Rd, Detroit, MI 48224"),
//                (name: "BERTS MARKET COMPLEX", image: "music2", address: "2727 Russell St, Detroit, MI 48207"),
//                (name: "BAKER KEYBOARD LOUNGE", image: "music3", address: "20510 Livernois, Detroit, MI 48221"),
//                (name: "SUBMERGE RECORDS TECHNO", image: "music4", address: "3000 E Grand Blvd, Detroit, MI 48202")
//            ]
//        )
//    }
//}
//
//
//
//
//#Preview {
//    NavigationStack { MusicListScreen() }
//}
//
