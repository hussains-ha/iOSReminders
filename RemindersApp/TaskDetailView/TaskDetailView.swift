//
//  TaskDetailView.swift
//  RemindersApp
//
//  Created by Hussain Hassan on 11/11/25.
//

import SwiftUI

struct TaskDetailView: View {
    let task: Task
    var body: some View {
        VStack(alignment: .center) {
            Text(task.title)
                .font(.title)
                .fontWeight(.bold)
            
            Text("Current Priority: \(task.priority.rawValue)")
                .fontWeight(.semibold)
            
            if let desc = task.description {
                Text("Here is a totally optional description \n \(desc)")
            }
        }
    }
}

#Preview {
    TaskDetailView(task: .init(title: "Hussain's Task", priority: .medium, description: "This is my totally import ant task that I creatively titled and am using as a proof of concept!!"))
}
