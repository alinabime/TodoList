//
//  CoreDataManager.swift
//  TodoList
//
//  Created by alinabi on 10/11/25.
//

import Foundation
import CoreData

final class CoreDataManager {
    let persistentComtainer: NSPersistentContainer
    
    var context: NSManagedObjectContext {
        persistentComtainer.viewContext
    }
    //MARK: - init
    init(inMemory: Bool = false) {
        persistentComtainer = NSPersistentContainer(name: "TodoModel")
        // create in memory for testing 
        if inMemory {
            let description = NSPersistentStoreDescription()
            description.url = URL(filePath: "/dev/null")
            persistentComtainer.persistentStoreDescriptions = [description]
        }
        
        persistentComtainer.loadPersistentStores { _, error in
            if let error = error {
                fatalError("❌ fail to load core data stack\(error.localizedDescription)")
            }
        }
        persistentComtainer.viewContext.automaticallyMergesChangesFromParent = true
    }
    //MARK: - save context
    func saveContext() {
        let context = context
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                context.rollback()
                print("❌error saving context\(error.localizedDescription)")
            }
        }
    }
}

extension CoreDataManager {
    /// A static instance for SwiftUI previews (uses in-memory store)
    static var preview:CoreDataManager = {
        let manager = CoreDataManager(inMemory: true)
        let context = manager.persistentComtainer.viewContext
        
        // Add sample todo for preview
        for i in 1...3 {
            let todo = TodoItem(context: context)
            todo.title = "Test todo\(i)"
            todo.isDone = i % 2 == 0
            todo.dateCreated = Date()
        }
        try? context.save()
        return manager
    }()
}
