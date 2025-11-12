//
//  TaskView.swift
//  RemindersApp
//
//  Created by Hussain Hassan on 11/11/25.
//

import SwiftUI
import Observation

struct TaskView: View {
    @Bindable var vm: TaskViewModel
    var body: some View {
        NavigationView {
            VStack (alignment: .center) {
                HStack {
                    TextField("New Task Name", text: $vm.newTaskTitle)
                        .textFieldStyle(.roundedBorder)
                    
                    Picker("Priority", selection: $vm.selectedPriority) {
                        ForEach(Priority.allCases, id: \.self) {priority in
                            Text(priority.rawValue.capitalized)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Button("Add") {
                        vm.addTask()
                    }
                }
                
                Text("Kanye West Motivational Quote: \(vm.currentQuote)")
                    .fontWeight(.semibold)
                
                
                List {
                    ForEach(vm.getAllSortedTasks()) { task in
                        HStack {
                            NavigationLink {
                                TaskDetailView(task: task)
                            } label: {
                                Text(task.title)
                                Spacer()
                                Text(task.priority.rawValue.capitalized)
                            }
                        }
                        .contentShape(Rectangle())
                    }
                    .onDelete { indexSet in
                        let tasks = vm.getAllTasks()
                        indexSet.map { tasks[$0] }.forEach { task in
                            vm.deleteTask(task)
                        }
                    }
                }
            }
        }
        .navigationTitle("Task")
        .padding(.horizontal, 10)
        .task {
            let result = try! await vm.fetchMotivationQuote()
            
            switch result {
            case .success(let quote):
                vm.currentQuote = quote
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
    

}

#Preview {
    TaskView(vm: TaskViewModel())
}

