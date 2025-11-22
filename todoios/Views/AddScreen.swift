//
//  TodoAddScreen.swift
//  todoios
//
//  Created by arga on 22/11/25.
//
import SwiftUI
import SwiftData

struct AddScreen: View {
    @EnvironmentObject var appRouter: AppRouter

    @StateObject var viewModel = AddViewModel(
        with: TodoDataSource(
            container: AppContextManager.shared.container,
            context: AppContextManager.shared.context
        )
    )
    
    var body: some View {
        Form {
            Section {
                TextField(
                    "Title",
                    text: $viewModel.title
                )
                Toggle("Completed", isOn: $viewModel.isCompleted)
            }
            Button("Save") {
                viewModel.add() {
                    appRouter.back()
                }
            }
        }
        
    }
}

#Preview {
    AddScreen()
}
