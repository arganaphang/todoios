//
//  Todo.swift
//  todoios
//
//  Created by arga on 22/11/25.
//
import SwiftData
import Foundation

@Model
class Todo {
    @Attribute(.unique) var id: UUID = UUID()
    var title: String
    var isCompleted: Bool
    var createdAt: Date
    
    init(title: String, isCompleted: Bool, createdAt: Date) {
        self.title = title
        self.isCompleted = isCompleted
        self.createdAt = createdAt
    }
}
