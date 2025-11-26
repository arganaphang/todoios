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
    @ObservedObject var store: TodoStore
    
    var body: some View {
        VStack {
            List {
                ForEach(store.state.todos) { todo in
                    HStack {
                        Text(todo.title)
                        Spacer()
                        Button {
                            store.send(.toggle(todo: todo))
                        } label: {
                            Image(systemName: todo.isCompleted ? "checkmark.circle" : "circle")
                        }.foregroundColor(todo.isCompleted ? .green : .gray)
                            
                    }
                }
                .onDelete(perform: { offsets in
                    offsets.forEach { idx in
                        store.send(.delete(todo: store.state.todos[idx]))
                    }
                })
            }
            .refreshable {
                store.send(.load)
            }
            .overlay {
                if store.state.todos.isEmpty {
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
            if !store.state.todos.isEmpty {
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
            store.send(.load)
        }
    }
}

#Preview {
    let store = TodoStore(dataSource: TodoDataSource(
        container: AppContextManager.shared.container,
        context: AppContextManager.shared.context
    ))
    ListScreen(store: store).environmentObject(AppRouter())
}
