//
//  Task.swift
//  RemindersApp
//
//  Created by Hussain Hassan on 11/11/25.
//

import Foundation

struct Task: Identifiable, Equatable {
    let id = UUID()
    let title: String
    var priority: Priority
    var description: String?
    var isCompleted: Bool = false
    
    mutating func toggleCompleted() {
        isCompleted.toggle()
    }
}

enum Priority: String, CaseIterable {
    case low, medium, high
}
