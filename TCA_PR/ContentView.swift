//
//  ContentView.swift
//  TCA_PR
//
//  Created by 김민준 on 8/15/25.
//

import SwiftUI
import ComposableArchitecture


struct ContentView: View {
    let store: StoreOf<CounterFeature>
    
    var body: some View {
        CounterView(store: store)
    }
}

