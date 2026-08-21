//
//  ChatViewModel.swift
//  Automation Exercise
//
//

import SwiftUI

@Observable
final class ChatViewModel {
    private let chatSession = ChatSession()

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

    func send(_ raw: String? = nil) {
        let text = (raw ?? draft).trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, !isThinking else { return }

        draft = ""
        messages.append(ChatMessage(sender: .user, text: text))
        isThinking = true

        Task {
            do {
                let reply = try await chatSession.respond(to: text)
                await MainActor.run {
                    isThinking = false
                    messages.append(ChatMessage(sender: .bot, text: reply))
                }
            } catch {
                await MainActor.run {
                    isThinking = false
                    messages.append(ChatMessage(
                        sender: .bot,
                        text: "Maaf, aku lagi nggak bisa jawab itu. Coba lagi sebentar lagi ya."
                    ))
                }
            }
        }
    }
}
