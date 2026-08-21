//
//  ChatViewModel.swift
//  Automation Exercise
//
//  Balasan masih di-mock. Nanti diganti Foundation Models session + tool calling.
//

import SwiftUI

@Observable
final class ChatViewModel {
    private var store: TransactionStore?

    var messages: [ChatMessage] = [
        ChatMessage(
            sender: .bot,
            text: "Hai Ivone! Aku Fina, asisten keuanganmu. Cerita aja pengeluaranmu pakai bahasa sehari-hari, atau tanya apa pun soal duitmu."
        )
    ]
    var draft: String = ""
    var isThinking: Bool = false

    let suggestions = [
        "kopi 25rb tadi pagi",
        "Pengeluaran minggu ini berapa?",
        "Ada yang aneh nggak?",
        "Buatkan laporan mingguan"
    ]

    var canSend: Bool {
        !draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isThinking
    }

    func attach(store: TransactionStore) {
        self.store = store
    }

    func send(_ raw: String? = nil) {
        let text = (raw ?? draft).trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, !isThinking else { return }

        draft = ""
        messages.append(ChatMessage(sender: .user, text: text))
        isThinking = true

        Task {
            try? await Task.sleep(for: .seconds(1.1))
            await MainActor.run {
                isThinking = false
                let reply = Self.mockReply(for: text)
                if let receipt = reply.receipt {
                    store?.add(
                        title: receipt.title,
                        category: receipt.category,
                        amount: receipt.amount,
                        emoji: receipt.emoji
                    )
                }
                messages.append(reply)
            }
        }
    }

    private static func mockReply(for text: String) -> ChatMessage {
        let lower = text.lowercased()

        if lower.contains("laporan") || lower.contains("report") {
            return ChatMessage(
                sender: .bot,
                text: "Minggu ini kamu habis Rp 412.000 — turun 12% dari minggu lalu. Porsi terbesar ada di Makanan (Rp 236.000), dan kamu berhasil nahan pengeluaran transport di bawah biasanya."
            )
        }
        if lower.contains("aneh") || lower.contains("anomali") || lower.contains("alert") {
            return ChatMessage(
                sender: .bot,
                text: "Ada satu yang menonjol: belanja online Rp 180.000 hari Sabtu, sekitar 3x rata-rata transaksi harianmu. Sisanya masih dalam pola normal."
            )
        }
        if lower.contains("berapa") || lower.contains("total") || lower.contains("pengeluaran") {
            return ChatMessage(
                sender: .bot,
                text: "Sampai hari ini kamu sudah mengeluarkan Rp 412.000 dari budget mingguan Rp 500.000. Masih sisa Rp 88.000."
            )
        }

        return ChatMessage(
            sender: .bot,
            text: "Oke, sudah aku catat ya!",
            receipt: .init(title: "Kopi", category: "Makanan & Minuman", amount: 25_000, emoji: "☕️")
        )
    }
}
