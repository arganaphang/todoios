//
//  TodoStore.swift
//  todoios
//
//  Created by arga on 26/11/25.
//
import Foundation
import Combine

@MainActor
final class TodoStore: ObservableObject {
    @Published private(set) var state: TodoState
    
    private let reducer: (TodoState, TodoIntent, TodoDataSource) -> (TodoState, [Effect])
    private var effectCancellables: [UUID:Any] = [:]
    private let dataSource: TodoDataSource
    
    init(
        initialState: TodoState = TodoState(),
        reducer: @escaping (TodoState, TodoIntent, TodoDataSource) -> (TodoState, [Effect]) = todoReducer,
        dataSource: TodoDataSource
    ) {
        self.state = initialState
        self.reducer = reducer
        self.dataSource = dataSource
    }
    
    func send(_ intent: TodoIntent) {
        let (newState, effects) = reducer(state, intent, dataSource)
        
        Task { @MainActor in
            self.state = newState
        }
        
        // Run Side Effects
        for effect in effects {
            effect.run { [weak self] returnedIntent in
                Task { @MainActor in
                    self?.send(returnedIntent)
                }
            }
        }
    }
}
