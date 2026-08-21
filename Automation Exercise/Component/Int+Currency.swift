//
//  Int+Currency.swift
//  Automation Exercise
//

import Foundation

extension Int {
    /// "Rp25.000" — format mata uang Rupiah lewat FormatStyle bawaan Foundation.
    /// Locale di-pin ke id_ID supaya pemisah ribuan & posisi simbol konsisten
    /// terlepas dari locale sistem device, bukan dibangun manual dari string.
    var rupiah: String {
        formatted(
            .currency(code: "IDR")
                .locale(Locale(identifier: "id_ID"))
                .precision(.fractionLength(0))
        )
    }

    /// "500rb", "1jt" — label ringkas untuk preset chip.
    var shortRupiah: String {
        if self >= 1_000_000 {
            let millions = Double(self) / 1_000_000
            return millions.truncatingRemainder(dividingBy: 1) == 0
                ? "\(Int(millions))jt"
                : String(format: "%.1fjt", millions)
        }
        if self >= 1_000 {
            return "\(self / 1_000)rb"
        }
        return "\(self)"
    }
}
