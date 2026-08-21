//
//  ChatMessage.swift
//  Automation Exercise
//

import Foundation

struct ChatMessage: Identifiable, Equatable {
    enum Sender { case user, bot }

    let id = UUID()
    let sender: Sender
    let text: String
    /// Kartu ringkasan transaksi yang menempel di bawah balasan bot (opsional).
    var receipt: Receipt?

    struct Receipt: Equatable {
        let title: String
        let category: String
        let amount: Int
        let emoji: String
    }
}
