//
//  Reminder App.swift
//  IReminder
//
//  Created by Marc Shearer on 07/02/2023.
//

import SwiftUI
import CoreData

@main
struct ReminderApp: App {
    
    public let context = PersistenceController.shared.container.viewContext
    
    init() {
        CoreData.context = context
        
        MyApp.shared.start()
    }
    
    var body: some Scene {
        MyScene()
    }
}

struct MyScene: Scene {
    @Environment(\.scenePhase) private var scenePhase
    
    var body: some Scene {
        WindowGroup {
            ReminderListView()
                .navigationTitle("Reminder List")
                .fixedSize(horizontal: true, vertical: true)
        }
        .windowResizability(.contentSize)
        .onChange(of: scenePhase, initial: false) { (_, phase) in
            if phase == .active {
                
            }
        }
    }
}
