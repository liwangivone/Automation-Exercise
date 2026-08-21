//
//  BudgetPresetChips.swift
//  Automation Exercise
//
//  Pintasan pilihan nominal umum, biar pengguna nggak wajib mengetik manual.
//

import SwiftUI

struct BudgetPresetChips: View {
    @Binding var amount: Int
    let presets: [Int]

    var body: some View {
        HStack(spacing: 10) {
            ForEach(presets, id: \.self) { preset in
                let isSelected = amount == preset

                Button {
                    amount = preset
                } label: {
                    Text(preset.shortRupiah)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(isSelected ? .white : Theme.accentText)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(isSelected ? Theme.accent : Theme.surface, in: .capsule)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

#Preview {
    @Previewable @State var amount = 500_000
    BudgetPresetChips(amount: $amount, presets: [300_000, 500_000, 1_000_000, 2_000_000])
        .padding()
}
