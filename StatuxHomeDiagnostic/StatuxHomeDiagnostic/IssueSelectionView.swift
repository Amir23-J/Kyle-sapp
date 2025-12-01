//
//  IssueSelectionView.swift
//  Statux Home Diagnostic
//
//  Issue selection page - Screen 2
//

import SwiftUI

struct IssueSelectionView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedIssue: HVACIssue = .none
    @State private var showDiagnostic: Bool = false

    var body: some View {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Custom navigation bar
                HStack {
                    Button(action: {
                        let generator = UIImpactFeedbackGenerator(style: .light)
                        generator.impactOccurred()
                        dismiss()
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 17, weight: .semibold))
                            Text("Back")
                                .font(.system(size: 17, weight: .regular))
                        }
                        .foregroundColor(.appBlue)
                    }
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 8)

                // Main content
                VStack(spacing: 32) {
                    // Title
                    Text("Whats going on with your system?")
                        .font(.system(size: 28, weight: .bold, design: .default))
                        .foregroundColor(.primaryText)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                        .padding(.top, 24)

                    // Picker
                    VStack(alignment: .leading, spacing: 8) {
                        Menu {
                            ForEach(HVACIssue.allCases) { issue in
                                Button(action: {
                                    selectedIssue = issue
                                    let generator = UIImpactFeedbackGenerator(style: .light)
                                    generator.impactOccurred()
                                }) {
                                    HStack {
                                        Text(issue.rawValue)
                                        if selectedIssue == issue {
                                            Spacer()
                                            Image(systemName: "checkmark")
                                        }
                                    }
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedIssue.rawValue)
                                    .font(.system(size: 17, weight: .regular))
                                    .foregroundColor(selectedIssue.isPlaceholder ? .tertiaryText : .primaryText)
                                Spacer()
                                Image(systemName: "chevron.up.chevron.down")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.secondaryText)
                            }
                            .padding(.horizontal, 16)
                        }
                        .customPickerStyle()
                    }
                    .padding(.horizontal, 32)

                    Spacer()
                }

                // View diagnostic button
                VStack(spacing: 24) {
                    Button(action: {
                        showDiagnostic = true
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "lock.fill")
                                .font(.system(size: 18, weight: .semibold))
                            Text("VIEW DIAGNOSTIC")
                        }
                    }
                    .buttonStyle(PrimaryButtonStyle(isEnabled: !selectedIssue.isPlaceholder))
                    .disabled(selectedIssue.isPlaceholder)
                    .padding(.horizontal, 32)

                    // Footer
                    FooterView()
                }
                .padding(.bottom, 40)
            }
        }
        .navigationBarHidden(true)
        .alert("Diagnostic", isPresented: $showDiagnostic) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Diagnostic for: \(selectedIssue.rawValue)\n\nThis feature will provide detailed diagnostic information in the full version.")
        }
    }
}

#Preview {
    IssueSelectionView()
}
