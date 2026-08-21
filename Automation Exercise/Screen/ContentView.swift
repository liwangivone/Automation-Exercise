//
//  ContentView.swift
//  Automation Exercise
//
//  Created by Ivone Liwang on 19/08/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var budgetStore = BudgetStore()

    var body: some View {
        Group {
            if budgetStore.hasBudget {
                ChatView()
            } else {
                BudgetOnboardingView()
            }
        }
        .environment(budgetStore)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Transaction.self, inMemory: true)
}
