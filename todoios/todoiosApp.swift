//
//  todoiosApp.swift
//  todoios
//
//  Created by arga on 03/11/25.
//

import SwiftUI
import SwiftData

@main
struct todoiosApp: App {
    @StateObject var appRouter = AppRouter()
    var body: some Scene {
        WindowGroup {
            MainApp()
        }
        .environmentObject(appRouter)
    }
}


struct MainApp: View {
    @EnvironmentObject var appRouter: AppRouter
    
    let todoStore = TodoStore(dataSource: TodoDataSource(
        container: AppContextManager.shared.container,
        context: AppContextManager.shared.context
    ))
    
    var body: some View {
        NavigationStack(path: $appRouter.path) {
            ListScreen(store: todoStore)
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .add:
                        AddScreen(store: todoStore)
                    case .list:
                        ListScreen(store: todoStore)
                    }
                }
        }
    }
}
