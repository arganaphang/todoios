//
//  AppContextManager.swift
//  todoios
//
//  Created by arga on 22/11/25.
//

import Foundation
import SwiftData

class AppContextManager {
    static let shared = AppContextManager()
    
    var container: ModelContainer?
    var context: ModelContext?
    
    private init() {
        do {
            container = try {
                let schema = Schema([Todo.self,])
                let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
                let container = try ModelContainer(for: schema, configurations: [modelConfiguration])
                return container
            }()
            if let container {
                context = ModelContext(container)
            }
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }
}
