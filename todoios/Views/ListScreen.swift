//
//  ContentView.swift
//  todoios
//
//  Created by arga on 03/11/25.
//

import SwiftUI
import SwiftData

struct ListScreen: View {
    @EnvironmentObject var appRouter: AppRouter
    
    @StateObject var viewModel = ListViewModel(
        with: TodoDataSource(
            container: AppContextManager.shared.container,
            context: AppContextManager.shared.context
        )
    )
    
    var body: some View {
        VStack {
            List {
                ForEach(viewModel.todos) { todo in
                    HStack {
                        Text(todo.title)
                        Spacer()
                        Button {
                            viewModel.toggleTodo(todo)
                        } label: {
                            Image(systemName: todo.isCompleted ? "checkmark.circle" : "circle")
                        }.foregroundColor(todo.isCompleted ? .green : .gray)
                            
                    }
                }
                .onDelete(perform: viewModel.delete)
            }
            .refreshable {
                viewModel.loadTodos()
            }
            .overlay {
                if viewModel.todos.isEmpty {
                    ContentUnavailableView {
                        Label("Empty Todo List",systemImage: "tray.fill")
                    } description: {
                        Text("Try add some todo")
                    } actions: {
                        Button(action: {
                            appRouter.push(to: .add)
                        }) {
                            Text("Add new Todo")
                        }
                    }
                }
            }
        }
        .toolbar {
            if !viewModel.todos.isEmpty {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        appRouter.push(to: .add)
                    }, label: {
                        Image(systemName: "plus")
                    })
                }
            }
        }
        .onAppear {
        viewModel.loadTodos()
        }
    }
}

#Preview {
    ListScreen()
}
