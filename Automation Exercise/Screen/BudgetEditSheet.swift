//
//  BudgetEditSheet.swift
//  Automation Exercise
//
//  Sheet untuk mengubah budget mingguan dari `ChatView` — dibuka dari kartu
//  budget atau ikon pie-chart di header.
//

import SwiftUI

struct BudgetEditSheet: View {
    @Environment(BudgetStore.self) private var budgetStore
    @Environment(\.dismiss) private var dismiss
    @State private var amount = 0

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.background.ignoresSafeArea()

                VStack(spacing: 24) {
                    Text("Perubahan berlaku langsung untuk minggu ini.")
                        .font(.subheadline)
                        .foregroundStyle(Theme.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)

                    BudgetEditorContent(
                        amount: $amount,
                        confirmTitle: "Simpan"
                    ) {
                        budgetStore.weeklyBudget = amount
                        dismiss()
                    }
                    .padding(.horizontal, 28)

                    Spacer()
                }
                .padding(.top, 16)
            }
            .navigationTitle("Edit Budget")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Batal") { dismiss() }
                        .foregroundStyle(Theme.accentText)
                }
            }
        }
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
        .task {
            amount = budgetStore.weeklyBudget
        }
    }
}

#Preview {
    Text("Chat")
        .sheet(isPresented: .constant(true)) {
            BudgetEditSheet()
                .environment(BudgetStore())
        }
}
