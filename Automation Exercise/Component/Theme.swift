//
//  Theme.swift
//  Automation Exercise
//
//  Palet flat hitam–sage (tanpa gradient). Semua warna permukaan/teks
//  adaptif terhadap light & dark mode.
//

import SwiftUI

enum Theme {
    // MARK: - Aksen (flat, satu warna sage — tidak ada gradient)

    static let sage = Color(red: 0.61, green: 0.69, blue: 0.53)

    static let accent: Color = sage


    static let textPrimary = adaptive(
        light: Color(red: 0.10, green: 0.11, blue: 0.09),
        dark: Color(red: 0.95, green: 0.97, blue: 0.94)
    )

    static let textSecondary = adaptive(
        light: Color(red: 0.10, green: 0.11, blue: 0.09).opacity(0.55),
        dark: Color(red: 0.95, green: 0.97, blue: 0.94).opacity(0.55)
    )

    static let accentText = adaptive(
        light: sage,
        dark: Color(red: 0.78, green: 0.85, blue: 0.72)
    )

    static let surface = adaptive(
        light: Color(red: 0.93, green: 0.95, blue: 0.91),
        dark: Color(red: 0.11, green: 0.13, blue: 0.10)
    )

    static let surfaceStrong = adaptive(
        light: .white,
        dark: Color(red: 0.16, green: 0.18, blue: 0.15)
    )

    static let bar = adaptive(
        light: Color(red: 0.97, green: 0.98, blue: 0.96),
        dark: Color(red: 0.06, green: 0.07, blue: 0.06)
    )

    static let background = adaptive(
        light: Color(red: 0.98, green: 0.99, blue: 0.97),
        dark: Color(red: 0.05, green: 0.06, blue: 0.05)
    )


    static let shadow = adaptive(
        light: sage.opacity(0.20),
        dark: .black.opacity(0.6)
    )


    private static func adaptive(light: Color, dark: Color) -> Color {
        Color(uiColor: UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
        })
    }
}
