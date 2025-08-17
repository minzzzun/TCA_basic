//
//  CounterFeature.swift
//  TCA_PR
//
//  Created by 김민준 on 8/15/25.
//

import ComposableArchitecture
import SwiftUI

struct CounterFeature: Reducer {
    @Dependency(\.continuousClock) var clock
    
    struct State : Equatable {
        var count = 0
    }
    
    enum Action: Equatable{
        case incrementButtonTapped
        case decrementButtonTapped
    }
    
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
        
            case .decrementButtonTapped:
                
                state.count -= 1
                return .none
            case .incrementButtonTapped:
                state.count += 1
                return .none
            }
        }
    }
}
