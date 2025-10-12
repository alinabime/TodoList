//
//  TodoViewModel.swift
//  TodoList
//
//  Created by alinabi on 10/11/25.
//

import Foundation
import CoreData
import Combine
import SwiftUI

@MainActor
final class TodoViewModel: ObservableObject {
    
    @Published var todos: [TodoItem] = []
    @Published var newTodoTitle: String = ""
    
    private var coreDataManager: CoreDataManager
    
    //MARK: - init 
    init(coreDataManager: CoreDataManager) {
        self.coreDataManager = coreDataManager
        fetchTodos()
    }
    
    //MARK: - CRUD Operation
    func fetchTodos() {
        let requst: NSFetchRequest<TodoItem> = TodoItem.fetchRequest()
        requst.sortDescriptors = [NSSortDescriptor(keyPath: \TodoItem.dateCreated, ascending: false)]
        do {
            todos = try coreDataManager.context.fetch(requst)
        } catch  {
            print("❌ error fetching data from sqlite data base\(error.localizedDescription)")
        }
    }
    func addTodo() {
        guard !newTodoTitle.emptyOrWhiteSpaces else {return}
                
            let todo = TodoItem(context: coreDataManager.context)
            todo.title = newTodoTitle
            todo.id = UUID()
            todo.dateCreated = Date()
            todo.isDone = false
        
        coreDataManager.saveContext()
        fetchTodos()
        newTodoTitle = ""
    }
    
    func toggleDone(for todo: TodoItem) {
        todo.isDone.toggle()
        coreDataManager.saveContext()
        fetchTodos()
    }
    func delete(at offSet: IndexSet) {
        offSet.map {todos[$0]}
            .forEach(coreDataManager.context.delete)
        coreDataManager.saveContext()
        fetchTodos()
    }
}
