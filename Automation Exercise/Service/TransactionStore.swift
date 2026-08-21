//
//  TransactionStore.swift
//  Automation Exercise
//
//  Titik akses tunggal ke data transaksi lewat SwiftData. ChatViewModel
//  memanggil ini untuk mencatat & membaca transaksi; nanti di Cycle 3
//  fungsi-fungsi query di sini yang akan dipanggil dari dalam `Tool`.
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
