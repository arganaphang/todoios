//
//  TodoIntent.swift
//  todoios
//
//  Created by arga on 26/11/25.
//

enum TodoIntent {
    case load
    case add(todo: Todo)
    case delete(todo: Todo)
    case toggle(todo: Todo)
}
