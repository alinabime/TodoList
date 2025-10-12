//
//  TodoCellView.swift
//  TodoList
//
//  Created by alinabi on 10/12/25.
//

import SwiftUI

struct TodoCellView: View {
    let todo: TodoItem
    @StateObject var vm: TodoViewModel
    var body: some View {
        HStack {
            Image(systemName: todo.isDone ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(todo.isDone ? .green : .gray)
                .onTapGesture {
                    vm.toggleDone(for: todo)
                }
            VStack(alignment: .leading) {
                Text(todo.title ?? "")
//                                .strikethrough(todo.isDone, color: .gray)
                Text(todo.dateCreated ?? Date(),style: .date)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            
        }
    }
}

//#Preview {
//    // For preview, we use an in-memory CoreDataManager
//    let manager = CoreDataManager(inMemory: true)
//    let vm = TodoViewModel(coreDataManager: manager)
//    
//    // Create a fake todo for preview
//    let todo = TodoItem(context: manager.persistentComtainer.viewContext)
//    todo.title = "Preview Task"
//    todo.isDone = false
//    todo.dateCreated = Date()
//    
//    TodoCellView(todo: todo, vm: vm)
//        .previewLayout(.sizeThatFits)
//        .padding()
//}
