//
//  LandingView.swift
//  Statux Home Diagnostic
//
//  Landing page - Screen 1
//

import SwiftUI

struct LandingView: View {
    @Binding var navigateToIssueSelection: Bool

    var body: some View {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // Main content
                VStack(spacing: 16) {
                    Text("Tell me your issue.")
                        .font(.system(size: 36, weight: .bold, design: .default))
                        .foregroundColor(.primaryText)
                        .multilineTextAlignment(.center)

                    Text("Statux Home Diagnostic")
                        .font(.system(size: 18, weight: .regular, design: .default))
                        .foregroundColor(.secondaryText)
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, 32)

                Spacer()

                // Start diagnostic button
                VStack(spacing: 24) {
                    Button(action: {
                        navigateToIssueSelection = true
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "sparkles")
                                .font(.system(size: 20, weight: .semibold))
                            Text("START DIAGNOSTIC")
                        }
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .padding(.horizontal, 32)

                    // Footer
                    FooterView()
                }
                .padding(.bottom, 40)
            }
        }
        .navigationBarHidden(true)
    }
}

// Reusable footer component
struct FooterView: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("CREATED WITH ADALO")
                .font(.system(size: 11, weight: .medium, design: .default))
                .foregroundColor(.footerText)
                .tracking(1)

            // Adalo rainbow logo representation
            HStack(spacing: 2) {
                RainbowBar(color: .red)
                RainbowBar(color: .orange)
                RainbowBar(color: .yellow)
                RainbowBar(color: .green)
                RainbowBar(color: .blue)
                RainbowBar(color: .purple)
            }
            .frame(width: 60, height: 4)
        }
    }
}

struct RainbowBar: View {
    let color: Color

    var body: some View {
        Rectangle()
            .fill(color)
            .frame(maxWidth: .infinity)
    }
}

#Preview {
    LandingView(navigateToIssueSelection: .constant(false))
}
