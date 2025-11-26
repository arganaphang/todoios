//
//  TodoReducer.swift
//  todoios
//
//  Created by arga on 26/11/25.
//

import Foundation

struct Effect {
    let id: UUID = UUID()
    
    let run: (@escaping (TodoIntent) -> Void) -> Void
}

@MainActor
func todoReducer(state: TodoState, intent: TodoIntent, dataSource: TodoDataSource) -> (TodoState, [Effect]) {
    var newState = state
    let effects: [Effect] = [] // TODO: Change this into var if needed, i change it into let because the fucking linter yelling at me
    
    switch intent {
    case .load:
        newState.todos = dataSource.load()
    case .add(let todo):
        dataSource.insert(todo)
        newState.todos.append(todo)
    case .delete(let todo):
        dataSource.delete(todo)
        newState.todos = newState.todos.filter{ item in item.id != todo.id}
    case .toggle(let todo):
        dataSource.update(todo)
        newState.todos = newState.todos.map { item in
            if item.id == todo.id {
                item.isCompleted.toggle()
            }
            return item
        }
    }
    
    return (newState, effects)
}
