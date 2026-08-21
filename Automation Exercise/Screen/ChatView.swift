//
//  ChatView.swift
//  Automation Exercise
//
//  Halaman home: percakapan dengan asisten keuangan.
//

import SwiftUI
import SwiftData

struct ChatView: View {
    @State private var viewModel = ChatViewModel()
    @Environment(\.modelContext) private var modelContext
    @Environment(BudgetStore.self) private var budgetStore
    @FocusState private var inputFocused: Bool
    @State private var isEditingBudget = false

    @Query(sort: \Transaction.date, order: .reverse) private var transactions: [Transaction]

    private var weeklySpending: Int {
        let startOfWeek = Calendar.current.dateInterval(of: .weekOfYear, for: .now)?.start ?? .now
        return transactions
            .filter { $0.date >= startOfWeek }
            .reduce(0) { $0 + $1.amount }
    }

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            VStack(spacing: 0) {
                header
                conversation
                inputBar
            }
        }
        .onAppear {
            viewModel.attach(store: TransactionStore(context: modelContext))
        }
        .sheet(isPresented: $isEditingBudget) {
            BudgetEditSheet()
        }
    }

    // MARK: - Header

    private var header: some View {
        VStack(spacing: 14) {
            HStack(spacing: 12) {
                BotAvatar()

                VStack(alignment: .leading, spacing: 2) {
                    Text("Fina")
                        .font(.headline)
                        .foregroundStyle(Theme.textPrimary)
                    HStack(spacing: 5) {
                        Circle()
                            .fill(Color.green)
                            .frame(width: 6, height: 6)
                        Text("On-device · siap membantu")
                            .font(.caption)
                            .foregroundStyle(Theme.textSecondary)
                    }
                }

                Spacer()

                Button {
                    isEditingBudget = true
                } label: {
                    Image(systemName: "chart.pie.fill")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Theme.accentText)
                        .frame(width: 38, height: 38)
                        .background(Theme.surface, in: .circle)
                }
                .buttonStyle(.plain)
            }

            budgetCard
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 16)
    }

    private var budgetCard: some View {
        Button {
            isEditingBudget = true
        } label: {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("Pengeluaran minggu ini")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.85))

                    Spacer()

                    Image(systemName: "pencil")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.85))
                }

                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    Text(weeklySpending.rupiah)
                        .font(.title2.weight(.bold))
                    Text("/ \(budgetStore.weeklyBudget.rupiah)")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.8))
                }
                .foregroundStyle(.white)

                GeometryReader { proxy in
                    let progress = min(Double(weeklySpending) / Double(budgetStore.weeklyBudget), 1)
                    ZStack(alignment: .leading) {
                        Capsule().fill(.white.opacity(0.25))
                        Capsule().fill(.white).frame(width: proxy.size.width * progress)
                    }
                }
                .frame(height: 6)
            }
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.accent, in: .rect(cornerRadius: 22))
            .shadow(color: Theme.shadow, radius: 16, y: 8)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Percakapan

    private var conversation: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 14) {
                    ForEach(viewModel.messages) { message in
                        ChatBubble(message: message)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }

                    if viewModel.isThinking {
                        TypingBubble()
                    }

                    Color.clear.frame(height: 1).id(bottomAnchor)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 8)
            }
            .scrollDismissesKeyboard(.interactively)
            .onChange(of: viewModel.messages.count) { scrollToBottom(proxy) }
            .onChange(of: viewModel.isThinking) { scrollToBottom(proxy) }
        }
    }

    private let bottomAnchor = "bottom"

    private func scrollToBottom(_ proxy: ScrollViewProxy) {
        withAnimation(.spring(duration: 0.35)) {
            proxy.scrollTo(bottomAnchor, anchor: .bottom)
        }
    }

    // MARK: - Input

    private var inputBar: some View {
        VStack(spacing: 12) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(viewModel.suggestions, id: \.self) { suggestion in
                        Button {
                            viewModel.send(suggestion)
                        } label: {
                            Text(suggestion)
                                .font(.caption.weight(.medium))
                                .foregroundStyle(Theme.accentText)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .background(Theme.surface, in: .capsule)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }

            HStack(spacing: 10) {
                TextField("Tulis pengeluaran atau pertanyaan…", text: $viewModel.draft, axis: .vertical)
                    .lineLimit(1...4)
                    .font(.callout)
                    .foregroundStyle(Theme.textPrimary)
                    .focused($inputFocused)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 12)
                    .background(Theme.surfaceStrong, in: .capsule)
                    .onSubmit { viewModel.send() }

                Button {
                    viewModel.send()
                } label: {
                    Image(systemName: "arrow.up")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 46, height: 46)
                        .background(Theme.accent, in: .circle)
                }
                .buttonStyle(.plain)
                .opacity(viewModel.canSend ? 1 : 0.45)
                .disabled(!viewModel.canSend)
            }
            .padding(.horizontal, 20)
        }
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(Theme.bar.background(.ultraThinMaterial))
    }
}


#Preview {
    let budgetStore = BudgetStore()
    budgetStore.weeklyBudget = 500_000

    return ChatView()
        .modelContainer(for: Transaction.self, inMemory: true)
        .environment(budgetStore)
}
