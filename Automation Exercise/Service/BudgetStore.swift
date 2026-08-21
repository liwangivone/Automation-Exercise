//
//  BudgetStore.swift
//  Automation Exercise
//
//  Sumber kebenaran budget mingguan pengguna. Disimpan di UserDefaults
//  karena cuma satu angka preferensi, bukan koleksi data seperti transaksi.
//

import Foundation
import Observation

@Observable
final class BudgetStore {
    private static let key = "weeklyBudget"
    private let defaults: UserDefaults

    var weeklyBudget: Int {
        didSet { defaults.set(weeklyBudget, forKey: Self.key) }
    }

    var hasBudget: Bool { weeklyBudget > 0 }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.weeklyBudget = defaults.integer(forKey: Self.key)
    }
}
