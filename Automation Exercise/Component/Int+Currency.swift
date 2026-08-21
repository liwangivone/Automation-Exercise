//
//  Int+Currency.swift
//  Automation Exercise
//

import Foundation

extension Int {
    /// "25.000" — angka dengan pemisah ribuan, tanpa prefix mata uang.
    var grouped: String {
        let formatter = NumberFormatter()
        formatter.groupingSeparator = "."
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: self)) ?? "\(self)"
    }

    /// "Rp 25.000"
    var rupiah: String { "Rp " + grouped }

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
