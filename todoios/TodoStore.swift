//
//  TodoStore.swift
//  todoios
//
//  Created by arga on 26/11/25.
//
import Foundation
import Combine

final class TodoStore: ObservableObject {
    @Published private(set) var state: TodoState
    
    private let reducer: @MainActor (TodoState, TodoIntent, TodoDataSource) -> (TodoState, [Effect])
    private var effectCancellables: [UUID:Any] = [:]
    private let dataSource: TodoDataSource
    
    init(
        initialState: TodoState = TodoState(),
        reducer: @MainActor @escaping (TodoState, TodoIntent, TodoDataSource) -> (TodoState, [Effect]) = todoReducer,
        dataSource: TodoDataSource
    ) {
        self.state = initialState
        self.reducer = reducer
        self.dataSource = dataSource
    }
    
    @MainActor func send(_ intent: TodoIntent) {
        let (newState, effects) = reducer(state, intent, dataSource)
        
        DispatchQueue.main.async {
            self.state = newState
        }
        
        // Run Side Effects
        for effect in effects {
            effect.run { [weak self] returnedIntent in
                DispatchQueue.main.async {
                    self?.send(returnedIntent)
                }
            }
        }
    }
}
