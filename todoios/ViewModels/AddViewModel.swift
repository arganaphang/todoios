//
//  AddViewModel.swift
//  todoios
//
//  Created by arga on 22/11/25.
//
import Foundation
import SwiftUI

class AddViewModel: ObservableObject {
    private let dataSource: TodoDataSource
    @Published var title: String = ""
    @Published var isCompleted: Bool = false
    
    init(with dataSource: TodoDataSource) {
        self.dataSource = dataSource
    }
    
    func add(_ after: @escaping () -> Void) {
        Task { @MainActor in
            dataSource.insert(Todo(title: title, isCompleted: isCompleted, createdAt: .now))
            title = ""
            isCompleted = false
        }
        after()
    }
}
