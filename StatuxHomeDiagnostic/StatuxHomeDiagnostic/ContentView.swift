//
//  ContentView.swift
//  Statux Home Diagnostic
//
//  Main navigation container
//

import SwiftUI

struct ContentView: View {
    @State private var navigateToIssueSelection = false

    var body: some View {
        NavigationStack {
            LandingView(navigateToIssueSelection: $navigateToIssueSelection)
                .navigationDestination(isPresented: $navigateToIssueSelection) {
                    IssueSelectionView()
                }
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
}
