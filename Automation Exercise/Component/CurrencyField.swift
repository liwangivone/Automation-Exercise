//
//  CurrencyField.swift
//  Automation Exercise
//
//  Input nominal Rupiah besar dengan pemisah ribuan otomatis saat mengetik.
//  Pakai TextField(value:format:) bawaan SwiftUI (bukan manipulasi String
//  manual) supaya formatting & posisi kursor ditangani sistem — lebih tahan
//  terhadap ketikan cepat.
//

import SwiftUI

struct CurrencyField: View {
    @Binding var amount: Int
    var autofocus: Bool = true

    @State private var value: Int?
    @FocusState private var isFocused: Bool

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 6) {
            Text("Rp")
                .font(.title2.weight(.semibold))
                .foregroundStyle(Theme.textSecondary)

            TextField("0", value: $value, format: .number)
                .keyboardType(.numberPad)
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.textPrimary)
                .fixedSize()
                .focused($isFocused)
                .onChange(of: value) { _, newValue in
                    amount = newValue ?? 0
                }
                .onChange(of: amount) { _, newValue in
                    if newValue != (value ?? 0) {
                        value = newValue == 0 ? nil : newValue
                    }
                }
                .toolbar {
                    ToolbarItemGroup(placement: .keyboard) {
                        Spacer()
                        Button("Selesai") { isFocused = false }
                            .foregroundStyle(Theme.accentText)
                    }
                }
        }
        .environment(\.locale, Locale(identifier: "id_ID"))
        .onAppear {
            value = amount == 0 ? nil : amount
        }
        .task {
            guard autofocus else { return }
            try? await Task.sleep(for: .milliseconds(400))
            isFocused = true
        }
    }
}

#Preview {
    @Previewable @State var amount = 250_000
    CurrencyField(amount: $amount)
        .padding()
}
