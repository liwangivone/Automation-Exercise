//
//  TransactionStore.swift
//  Automation Exercise
//
//

import Foundation
import SwiftData

@MainActor
struct TransactionStore {
    let context: ModelContext

    @discardableResult
    func add(title: String, category: String, amount: Int, emoji: String) -> Transaction {
        let transaction = Transaction(title: title, category: category, amount: amount, emoji: emoji)
        context.insert(transaction)
        return transaction
    }

    func totalSince(_ date: Date) -> Int {
        let descriptor = FetchDescriptor<Transaction>(
            predicate: #Predicate { $0.date >= date }
        )
        let transactions = (try? context.fetch(descriptor)) ?? []
        return transactions.reduce(0) { $0 + $1.amount }
    }
}
