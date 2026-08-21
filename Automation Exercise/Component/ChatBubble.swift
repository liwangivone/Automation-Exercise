//
//  ChatBubble.swift
//  Automation Exercise
//

import SwiftUI

struct ChatBubble: View {
    let message: ChatMessage

    private var isUser: Bool { message.sender == .user }

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            if isUser { Spacer(minLength: 48) } else { BotAvatar(size: 28) }

            VStack(alignment: .leading, spacing: 10) {
                Text(message.text)
                    .font(.callout)
                    .foregroundStyle(isUser ? .white : Theme.textPrimary)

                if let receipt = message.receipt {
                    ReceiptCard(receipt: receipt)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background {
                if isUser {
                    Theme.accent
                } else {
                    Theme.surface
                }
            }
            .clipShape(BubbleShape(isUser: isUser))
            .shadow(color: Theme.shadow, radius: 10, y: 5)

            if !isUser { Spacer(minLength: 48) }
        }
    }
}

private struct BubbleShape: Shape {
    let isUser: Bool

    func path(in rect: CGRect) -> Path {
        Path(
            UIBezierPath(
                roundedRect: rect,
                byRoundingCorners: isUser
                    ? [.topLeft, .topRight, .bottomLeft]
                    : [.topLeft, .topRight, .bottomRight],
                cornerRadii: CGSize(width: 20, height: 20)
            ).cgPath
        )
    }
}

struct ReceiptCard: View {
    let receipt: ChatMessage.Receipt

    var body: some View {
        HStack(spacing: 12) {
            Text(receipt.emoji)
                .font(.title3)
                .frame(width: 40, height: 40)
                .background(Theme.accent.opacity(0.25), in: .rect(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 2) {
                Text(receipt.title)
                    .font(.subheadline.weight(.semibold))
                Text(receipt.category)
                    .font(.caption)
                    .lineLimit(2)
                    .foregroundStyle(Theme.textSecondary)
            }

            Spacer(minLength: 8)

            Text(receipt.amount.rupiah)
                .font(.subheadline.weight(.bold))
                .lineLimit(1)
                .fixedSize()
                .foregroundStyle(Theme.accentText)
        }
        .foregroundStyle(Theme.textPrimary)
        .padding(12)
        .background(Theme.surfaceStrong, in: .rect(cornerRadius: 16))
    }
}

struct BotAvatar: View {
    var size: CGFloat = 36

    var body: some View {
        Circle()
            .fill(Theme.accent)
            .frame(width: size, height: size)
            .overlay {
                Image(systemName: "sparkles")
                    .font(.system(size: size * 0.42, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .shadow(color: Theme.shadow, radius: 6, y: 3)
    }
}

struct TypingBubble: View {
    @State private var phase = 0

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            BotAvatar(size: 28)

            HStack(spacing: 5) {
                ForEach(0..<3, id: \.self) { index in
                    Circle()
                        .fill(Theme.accentText.opacity(phase == index ? 0.9 : 0.3))
                        .frame(width: 7, height: 7)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(Theme.surface, in: .rect(cornerRadius: 20))

            Spacer(minLength: 48)
        }
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(350))
                withAnimation(.easeInOut(duration: 0.25)) { phase = (phase + 1) % 3 }
            }
        }
    }
}
