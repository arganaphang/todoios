//
//  ListViewModel.swift
//  todoios
//
//  Created by arga on 22/11/25.
//
import Foundation
import SwiftUI
import Combine

class ListViewModel: ObservableObject {
    private let dataSource: TodoDataSource
    
    @Published var todos: [Todo] = []
    
    init(with dataSource: TodoDataSource) {
        self.dataSource = dataSource
    }
    
    func toggleTodo(_ todo: Todo) {
        todo.isCompleted.toggle()
        Task { @MainActor in
            dataSource.update(todo)
        }
    }
    
    func delete(at offsets: IndexSet) {
        Task { @MainActor in
            offsets.forEach { index in
                let todo = todos[index]
                dataSource.delete(todo)
            }
        }
        // REFETCH
        loadTodos()
    }
    
    func loadTodos() {
        Task { @MainActor in
            todos = dataSource.loadTodos()
        }
    }
}
