//
//  ListStadionView.swift
//  Opdracht4
//
//  Created by Jens Debakker on 21/10/2025.
//

import SwiftUI

struct ListStadionView: View {
    @Environment(WKDataStore.self) var store
    
    var body: some View {
        List(store.getAllLocations())
    }
}


