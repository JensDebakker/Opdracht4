//
//  ResultsView.swift
//  Opdracht4
//
//  Created by Jens Debakker on 21/10/2025.
//

import SwiftUI

struct ResultsView: View {
    @Environment(WKDataStore.self) var store
    var selectedTeam: String?
    
    var body: some View {
        
        VStack{
            Text("something")
        }
        
        NavigationSplitView {
            ListStadionView()
        } content: {
            ScoreListView()
        } detail: {
            DetailGameView()
        }

        
    }
}

