//
//  BudgetOnboardingView.swift
//  Automation Exercise
//
//  Layar pertama yang dilihat pengguna — menetapkan budget mingguan sebelum
//  masuk ke chat. `ContentView` menampilkan ini selama `budgetStore.hasBudget == false`.
//

import SwiftUI

struct BudgetOnboardingView: View {
    @Environment(BudgetStore.self) private var budgetStore
    @State private var amount = 0

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer(minLength: 24)

                VStack(spacing: 16) {
                    BotAvatar(size: 64)

                    VStack(spacing: 8) {
                        Text("Yuk atur budget mingguanmu")
                            .font(.title2.weight(.bold))
                            .foregroundStyle(Theme.textPrimary)
                            .multilineTextAlignment(.center)

                        Text("Fina bakal bantu kamu pantau pengeluaran berdasarkan angka ini. Bisa diubah kapan saja nanti.")
                            .font(.subheadline)
                            .foregroundStyle(Theme.textSecondary)
                            .multilineTextAlignment(.center)
                    }
                }
                .padding(.horizontal, 32)

                Spacer(minLength: 12)

                BudgetEditorContent(
                    amount: $amount,
                    confirmTitle: "Mulai"
                ) {
                    budgetStore.weeklyBudget = amount
                }
                .padding(.horizontal, 28)

                Spacer(minLength: 40)
            }
        }
    }
}

#Preview {
    BudgetOnboardingView()
        .environment(BudgetStore())
}
