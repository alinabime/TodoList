//
//  TodoListScreen.swift
//  TodoList
//
//  Created by alinabi on 10/11/25.
//

import SwiftUI

struct TodoListScreen: View {
    @StateObject  var vm: TodoViewModel
    @State private var showingAddScreen = false
    init(manager: CoreDataManager) {
        _vm = StateObject(wrappedValue: TodoViewModel(coreDataManager: manager))
    }
    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.todos,id: \.objectID) { todo in
                    TodoCellView(todo: todo, vm: vm)
                }
                .onDelete(perform: vm.delete)
            }
            .navigationTitle("Todos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddScreen.toggle()
                    } label: {
                        Image(systemName: "plus")
                    }

                }
            }
            .sheet(isPresented: $showingAddScreen) {
                AddTodoScreen(vm: vm)
            }
        }
    }
}

#Preview {
    TodoListScreen(manager: .preview )
}
