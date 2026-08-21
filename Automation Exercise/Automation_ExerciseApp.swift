//
//  Automation_ExerciseApp.swift
//  Automation Exercise
//
//  Created by Ivone Liwang on 19/08/26.
//

import SwiftUI
import SwiftData

@main
struct Automation_ExerciseApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Transaction.self)
    }
}
