//
//  Opdracht4App.swift
//  Opdracht4
//
//  Created by Jens Debakker on 21/10/2025.
//

import SwiftUI

@main
struct Opdracht4App: App {
    @State var store = WKDataStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView().environment(store)
        }
    }
}
