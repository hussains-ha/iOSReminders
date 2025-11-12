//
//  TaskViewModel.swift
//  RemindersApp
//
//  Created by Hussain Hassan on 11/11/25.
//

import Foundation
import SwiftUI

@Observable
class TaskViewModel {
    private var _tasks: [Task] = []
    var newTaskTitle: String = ""
    var selectedPriority: Priority = .medium
    var currentQuote: String = ""
    
    func addTask() {
        guard !newTaskTitle.isEmpty else { return }
        let newTask = Task(title: newTaskTitle, priority: selectedPriority)
        _tasks.append(newTask)
        newTaskTitle = ""
        selectedPriority = .medium
    }
    
    func getTask() {
        
    }
    
    func getAllTasks() -> [Task] {
        return _tasks
    }
    
    func getAllSortedTasks() -> [Task] {
        return _tasks.sorted { $0.priority.rawValue < $1.priority.rawValue }
    }
    
    func deleteTask(_ task: Task) {
        _tasks.removeAll { $0 == task }
    }
    
    func fetchMotivationQuote() async throws -> Result<String, Error>  {
        guard let url = URL(string: "https://api.kanye.rest/") else {
            return .failure(URLError(.badURL))
        }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .useDefaultKeys
            let quote: Quote = try decoder.decode(Quote.self, from: data)
            return .success(quote.quote)
        } catch {
            return .failure(error)
        }
    }
}


struct Quote: Codable {
    let quote: String
}
