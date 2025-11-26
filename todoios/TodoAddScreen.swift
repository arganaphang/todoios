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
    
    @ObservedObject var store: TodoStore
    @State var title = ""
    @State var isCompleted = false
    
    var body: some View {
        Form {
            Section {
                TextField(
                    "Title",
                    text: $title
                )
                Toggle("Completed", isOn: $isCompleted)
            }
            Button("Save") {
                store.send(
                    .add(
                        todo: Todo(title: title, isCompleted: isCompleted, createdAt: .now)
                    )
                )
                title = ""
                isCompleted = false
                appRouter.back()
            }
        }
        
    }
}

#Preview {
    let store = TodoStore(dataSource: TodoDataSource(
        container: AppContextManager.shared.container,
        context: AppContextManager.shared.context
    ))
    AddScreen(store: store).environmentObject(AppRouter())
}
