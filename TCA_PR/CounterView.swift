//
//  CounterView.swift
//  TCA_PR
//
//  Created by 김민준 on 8/15/25.
//

import SwiftUI
import ComposableArchitecture
import Dependencies

struct CounterView: View {
    let store: StoreOf<CounterFeature>

    var body: some View {
        WithViewStore(self.store, observe: { $0 }){ viewStore in
            
            Text("\(viewStore.count)")
            Form {
                Section {
                    Button("Decrement"){
                        viewStore.send(.decrementButtonTapped)
                    }
                    Button("Increment"){
                        viewStore.send(.incrementButtonTapped)
                    }

                }
            }
        }
    }
}

