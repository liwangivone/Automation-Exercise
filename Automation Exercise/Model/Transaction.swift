//
//  Transaction.swift
//  Automation Exercise
//
//  Satu baris transaksi yang disimpan secara persisten lewat SwiftData.
//

import Foundation
import SwiftData

@Model
final class Transaction {
    var title: String
    var category: String
    var amount: Int
    var date: Date
    var emoji: String

    init(
        title: String,
        category: String,
        amount: Int,
        date: Date = .now,
        emoji: String = "💳"
    ) {
        self.title = title
        self.category = category
        self.amount = amount
        self.date = date
        self.emoji = emoji
    }
}
