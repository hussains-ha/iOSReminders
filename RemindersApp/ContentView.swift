//
//  ContentView.swift
//  RemindersApp
//
//  Created by Hussain Hassan on 11/11/25.
//

import SwiftUI

struct ContentView: View {
    @State var taskViewModel: TaskViewModel = .init()
    var body: some View {
        NavigationStack {
            TaskView(vm: taskViewModel)
        }
    }
}

#Preview {
    ContentView()
}
