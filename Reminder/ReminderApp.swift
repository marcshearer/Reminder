//
//  ReminderApp.swift
//  Reminder
//
//  Created by Marc Shearer on 04/11/2025.
//

import SwiftUI
import CoreData

@main
struct ReminderApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
