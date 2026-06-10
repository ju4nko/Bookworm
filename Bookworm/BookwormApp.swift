//
//  BookwormApp.swift
//  Bookworm
//
//  Created by Juanjo on 10/06/2026.
//

import SwiftUI
import SwiftData

@main
struct BookwormApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Book.self)
    }
}
