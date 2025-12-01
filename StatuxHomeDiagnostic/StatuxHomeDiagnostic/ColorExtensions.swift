//
//  ColorExtensions.swift
//  Statux Home Diagnostic
//
//  Color scheme for the app
//

import SwiftUI

extension Color {
    // Primary colors
    static let appBackground = Color(red: 0.95, green: 0.95, blue: 0.97)
    static let appBlue = Color(red: 0.2, green: 0.5, blue: 1.0)
    static let appBlueDark = Color(red: 0.15, green: 0.4, blue: 0.85)

    // Text colors
    static let primaryText = Color.black
    static let secondaryText = Color.gray
    static let tertiaryText = Color(white: 0.6)

    // UI Element colors
    static let pickerBorder = Color(red: 0.2, green: 0.5, blue: 1.0)
    static let pickerBackground = Color.white
    static let overlayBackground = Color.black.opacity(0.3)

    // Footer colors
    static let footerText = Color(white: 0.7)
}
