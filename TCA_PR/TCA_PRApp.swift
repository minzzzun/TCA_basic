//
//  TCA_PRApp.swift
//  TCA_PR
//
//  Created by 김민준 on 8/15/25.
//

import SwiftUI
import ComposableArchitecture

@main
struct TCA_PRApp: App {
    let store  = Store(initialState: CounterFeature.State()){
        CounterFeature()
    }
    var body: some Scene {
        WindowGroup {
            CounterView(store: store )
                .preferredColorScheme(.light)
        }
    }
}
