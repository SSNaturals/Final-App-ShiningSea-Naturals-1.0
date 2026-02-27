//
//  ShiningSea_Naturals_2_0App.swift
//  ShiningSea Naturals 2.0
//
//  Created by Todd Yennior on 2/27/26.
//

import SwiftUI
import SwiftData

@main
struct ShiningSea_Naturals_2_0App: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
