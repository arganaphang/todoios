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
    
    var body: some View {
        NavigationStack(path: $appRouter.path) {
            ListScreen()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .add:
                        AddScreen()
                    case .list:
                        ListScreen()
                    }
                }
        }
    }
}
