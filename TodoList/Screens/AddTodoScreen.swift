//
//  AddTodoScreen.swift
//  TodoList
//
//  Created by alinabi on 10/11/25.
//

import SwiftUI

struct AddTodoScreen: View {
    @ObservedObject var vm: TodoViewModel
    
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        NavigationStack {
            Form {
                TextField("Add to do", text: $vm.newTodoTitle)
//                    .textFieldStyle(RoundedBorderTextFieldStyle())
            }
            .navigationTitle("Add To-Do")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        vm.addTodo()
                        dismiss()
                    }
                    .disabled(vm.newTodoTitle.emptyOrWhiteSpaces)
                    .buttonStyle(BorderedProminentButtonStyle())
                }
            }
        }
    }
}

#Preview {
    AddTodoScreen(vm: TodoViewModel(coreDataManager: .preview))
}
