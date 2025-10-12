//
//  String+Extensions.swift
//  TodoList
//
//  Created by alinabi on 10/11/25.
//

import Foundation

extension String {
    var emptyOrWhiteSpaces: Bool {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
