//
//  WelcomeView.swift
//  Opdracht4
//
//  Created by Jens Debakker on 21/10/2025.
//

import SwiftUI

struct WelcomeView: View {
    @Environment(WKDataStore.self) var store
    @State var selectedTeam: String?

    
    var body: some View {
            NavigationStack {
                VStack {
                    // Team selection list
                    List(store.getAllTeams(), id: \.self, selection: $selectedTeam) { team in
                        Text(team)
                    }

                    // Show button only if a team is selected
                    if let selectedTeam = selectedTeam {
                        NavigationLink("Next") {
                            ResultsView(selectedTeam: selectedTeam)
                        }
                        .buttonStyle(.borderedProminent)
                        .padding()
                    }
                }
                .navigationTitle("Selecteer Team")
            }
        }
}

