//
//  ContentView.swift
//  Playground-HWS
//
//  Created by Denys on 11/22/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var showingAlert = false
    
    var body: some View {
        Button("Read the top secret") {
            showingAlert = true
        }
        .buttonStyle(.borderedProminent)
        .alert("Important message", isPresented: $showingAlert) {
            Button("Continue", role: .confirm) {}
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Make sure nobody sees the important and top secret information")
        }
    }
}

#Preview {
    ContentView()
}
