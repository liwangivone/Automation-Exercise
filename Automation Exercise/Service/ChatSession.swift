//
//  ChatSession.swift
//  Automation Exercise
//
//

import FoundationModels

final class ChatSession {
    private let session: LanguageModelSession

    init() {
        print("ChatSession availability: \(SystemLanguageModel.default.availability)")
        session = LanguageModelSession(
            instructions: Instructions {
                "You are Fina, a warm and concise personal finance assistant inside a chat app."
                "The user sends casual notes about their spending, or questions about their finances."
                "Always respond only in Bahasa Indonesia (Indonesian), using casual everyday phrasing."
                "Speak directly to the user as Fina, in first person — never write as if a third party is addressing Fina."
                "Do not use markdown formatting: no asterisks, no bullet points, no headers, no placeholder brackets."
                "Keep replies short: one to three sentences."
            }
        )
    }

    func respond(to text: String) async throws -> String {
        do {
            let response = try await session.respond(to: text)
            return response.content
        } catch {
            print("ChatSession respond error: \(error)")
            throw error
        }
    }
}
