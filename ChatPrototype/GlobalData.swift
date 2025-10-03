//
//  GlobalData.swift
//  XploreDetroit
//
//  Created by Mohamed Kaid on 9/22/25.
//

import SwiftUI

// MARK: - Shared Item Shape
// If CityItem is already defined elsewhere (e.g., in CategoryListView.swift),
// comment this out to avoid a duplicate symbol.
 public typealias CityItem = (
     categoryId: String,  // e.g. "Auto", "Food", "Hotel", etc.
     name: String,        // display name
     image: String,       // Assets.xcassets image name
     address: String,     // street/city text
     desc: String,        // description blurb
     priceRange: String   // "$", "$$", "$20 – $50", etc.
 )

// MARK: - Global Data Source
/// Single source of truth for *all* categories.
/// Each screen filters this by `categoryId` (e.g., "Auto", "Food").
struct GlobalData {
    static let items: [CityItem] = [
        
        // =========================
        // AUTO
        // =========================
        (
            "Auto",
            "DETROIT AUTO SHOW",
            "detroitautoshowtlogo",
            "Huntington Place • One Washington Blvd • Detroit, MI 48226",
            "Annual international auto show featuring the latest cars and technology.",
            "$20 – $50"
        ),
        (
            "Auto",
            "AUTORAMA",
            "Autorama_Logo",
            "Huntington Place • One Washington Blvd • Detroit, MI 48226",
            "Indoor hot rod custom car show with hundreds of classic and modified vehicles.",
            "$15 – $30"
        ),
        (
            "Auto",
            "WOODWARD DREAM CRUISE",
            "DreamCruise_Logo",
            "Woodward Ave Corridor • Detroit Area",
            "World’s largest one-day celebration of classic cars along historic Woodward Avenue.",
            "Free – $10"
        ),
        
        // =========================
        // FOOD
        // =========================
        (
            "Food",
            "Buddy’s Pizza",
            "buddys_logo",
            "17125 Conant St • Detroit, MI 48212",
            "Home of the original Detroit-style square pizza.",
            "$$"
        ),
        (
            "Food",
            "Al-Ameer",
            "alameer_logo",
            "12710 W Warren Ave • Dearborn, MI 48126",
            "Award-winning Lebanese & Middle Eastern classics.",
            "$$"
        ),
        (
            "Food",
            "Lafayette Coney Island",
            "lafayette_coney_logo",
            "118 W Lafayette Blvd • Detroit, MI 48226",
            "Detroit’s iconic coney dog spot since 1920s.",
            "$"
        ),
        
        // =========================
        // HOTEL
        // =========================
        (
            "Hotel",
            "The Westin Book Cadillac",
            "book_cadillac_logo",
            "1114 Washington Blvd • Detroit, MI 48226",
            "Restored historic luxury hotel with modern amenities downtown.",
            "$$$"
        ),
        (
            "Hotel",
            "Shinola Hotel",
            "shinola_hotel_logo",
            "1400 Woodward Ave • Detroit, MI 48226",
            "Design-forward boutique hotel in the heart of downtown.",
            "$$$"
        ),
        (
            "Hotel",
            "MGM Grand Detroit",
            "mgm_grand_logo",
            "1777 3rd Ave • Detroit, MI 48226",
            "Upscale rooms, spa, and dining attached to a premier casino.",
            "$$–$$$"
        ),
        
        // =========================
        // HISTORY
        // =========================
        (
            "History",
            "The Henry Ford Museum",
            "henry_ford_logo",
            "20900 Oakwood Blvd • Dearborn, MI 48124",
            "Vast collection celebrating American innovation and industry.",
            "$20 – $40"
        ),
        (
            "History",
            "Motown Museum",
            "motown_logo",
            "2648 W Grand Blvd • Detroit, MI 48208",
            "The birthplace of Motown; tour Studio A and Hitsville U.S.A.",
            "$15 – $25"
        ),
        (
            "History",
            "Detroit Historical Museum",
            "detroit_historical_logo",
            "5401 Woodward Ave • Detroit, MI 48202",
            "Exhibits on Detroit’s auto, music, and cultural legacy.",
            "$10 – $15"
        ),
        
        // =========================
        // EVENTS
        // =========================
        (
            "Events",
            "Movement Music Festival",
            "movement_logo",
            "Hart Plaza • Detroit, MI 48226",
            "World-renowned electronic music festival every Memorial Day weekend.",
            "$$–$$$"
        ),
        (
            "Events",
            "Downtown Detroit Markets",
            "ddp_markets_logo",
            "Campus Martius • Detroit, MI 48226",
            "Seasonal pop-up shops, food, and local vendors.",
            "Free – $$"
        ),
        (
            "Events",
            "Arts, Beats & Eats",
            "abe_logo",
            "Downtown Royal Oak • MI",
            "Labor Day weekend festival with live music, food, and art.",
            "$ – $$"
        ),
        
        // =========================
        // MUSIC
        // =========================
        (
            "Music",
            "Fox Theatre",
            "fox_theatre_logo",
            "2211 Woodward Ave • Detroit, MI 48201",
            "Lavish 1928 theatre hosting concerts, comedy, and touring shows.",
            "$$"
        ),
        (
            "Music",
            "Aretha Franklin Amphitheatre",
            "aretha_amp_logo",
            "2600 Atwater St • Detroit, MI 48207",
            "Riverfront outdoor venue with summer concert series.",
            "$$"
        ),
        (
            "Music",
            "The Fillmore Detroit",
            "fillmore_logo",
            "2115 Woodward Ave • Detroit, MI 48201",
            "Historic venue for rock, hip-hop, and indie acts.",
            "$$"
        ),
        
        // =========================
        // TECH
        // (If Tech should be a list like others; otherwise, keep Tech() as a tools page)
        // =========================
        (
            "Tech",
            "TechTown Detroit",
            "techtown_logo",
            "440 Burroughs St • Detroit, MI 48202",
            "Startup incubator and coworking space supporting local founders.",
            "$"
        ),
        (
            "Tech",
            "Michigan Science Center",
            "mi_sci_logo",
            "5020 John R St • Detroit, MI 48202",
            "Interactive STEM exhibits and IMAX planetarium dome.",
            "$ – $$"
        ),
        (
            "Tech",
            "Apple Michigan Avenue (Demo Placeholder)",
            "apple_store_logo",
            "Demo Address • Detroit, MI",
            "Placeholder tech demo entry—replace or remove as needed.",
            "$$"
        )
    ]
}
