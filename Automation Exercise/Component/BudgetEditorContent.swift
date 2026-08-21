//
//  BudgetEditorContent.swift
//  Automation Exercise
//
//  Blok input budget yang dipakai bersama oleh onboarding & sheet edit:
//  kartu nominal besar, preset cepat, dan tombol konfirmasi.
//

import SwiftUI

struct BudgetEditorContent: View {
    @Binding var amount: Int
    var autofocus: Bool = true
    let confirmTitle: String
    let onConfirm: () -> Void

    private let presets = [300_000, 500_000, 1_000_000, 2_000_000]

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 12) {
                Text("BUDGET MINGGUAN")
                    .font(.caption.weight(.semibold))
                    .tracking(1)
                    .foregroundStyle(Theme.textSecondary)

                CurrencyField(amount: $amount, autofocus: autofocus)
            }
            .padding(.vertical, 28)
            .frame(maxWidth: .infinity)
            .background(Theme.surfaceStrong, in: .rect(cornerRadius: 24))
            .shadow(color: Theme.shadow, radius: 16, y: 8)

            BudgetPresetChips(amount: $amount, presets: presets)

            confirmButton
        }
    }

    private var confirmButton: some View {
        Button(action: onConfirm) {
            Text(confirmTitle)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Theme.accent, in: .rect(cornerRadius: 18))
        }
        .buttonStyle(.plain)
        .opacity(amount > 0 ? 1 : 0.45)
        .disabled(amount == 0)
    }
}

#Preview {
    @Previewable @State var amount = 0
    BudgetEditorContent(amount: $amount, confirmTitle: "Mulai") {}
        .padding(28)
}
