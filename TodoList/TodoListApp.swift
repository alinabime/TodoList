//
//  TodoListApp.swift
//  TodoList
//
//  Created by alinabi on 10/8/25.
//

import SwiftUI

@main
struct TodoListApp: App {
   private let manager = CoreDataManager()
    var body: some Scene {
        WindowGroup {
            TodoListScreen(manager: manager)
        }
    }
}
