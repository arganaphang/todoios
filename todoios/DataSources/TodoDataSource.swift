//
//  TodoDataSource.swift
//  todoios
//
//  Created by arga on 22/11/25.
//
import Foundation
import SwiftData

@MainActor
class TodoDataSource {
    private let container: ModelContainer?
    private let context: ModelContext?
    
    init(container: ModelContainer?, context: ModelContext?) {
        self.container = container
        self.context = context
    }
}

extension TodoDataSource {
    func insert(_ todo: Todo) {
        self.container?.mainContext.insert(todo)
        try? self.container?.mainContext.save()
    }
    
    func update(_ todo: Todo) {
        try? self.container?.mainContext.save()
    }
    
    func delete(_ todo: Todo) {
        self.container?.mainContext.delete(todo)
        try? self.container?.mainContext.save()
    }
    
    func loadTodos() -> [Todo] {
        let descriptor = FetchDescriptor<Todo>(sortBy: [SortDescriptor(\.createdAt, order: .forward)])
        let todosFetch = try? self.container?.mainContext.fetch(descriptor)
        return todosFetch ?? []
    }
}
