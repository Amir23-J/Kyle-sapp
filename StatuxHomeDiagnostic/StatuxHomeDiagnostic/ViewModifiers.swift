//
//  ViewModifiers.swift
//  Statux Home Diagnostic
//
//  Reusable view modifiers and button styles
//

import SwiftUI

// Primary button style with haptic feedback
struct PrimaryButtonStyle: ButtonStyle {
    var isEnabled: Bool = true

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 17, weight: .semibold, design: .default))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                isEnabled ?
                    (configuration.isPressed ? Color.appBlueDark : Color.appBlue) :
                    Color.gray.opacity(0.5)
            )
            .cornerRadius(28)
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
            .onChange(of: configuration.isPressed) { _, newValue in
                if newValue && isEnabled {
                    let generator = UIImpactFeedbackGenerator(style: .medium)
                    generator.impactOccurred()
                }
            }
    }
}

// Custom picker style
struct CustomPickerModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color.pickerBackground)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.pickerBorder, lineWidth: 2)
            )
    }
}

extension View {
    func customPickerStyle() -> some View {
        modifier(CustomPickerModifier())
    }
}
