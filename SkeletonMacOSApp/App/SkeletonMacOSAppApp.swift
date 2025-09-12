//
//  SkeletonMacOSAppApp.swift
//  SkeletonMacOSApp
//
//  Created by Anthony Stanners on 10/09/2025.
//

import SwiftUI
import ItMkLibrary

@main
struct SkeletonMacOSAppApp: App {
    
    // MARK: --- Global Variabless
//    @ObservedObject static var gGlobalAlert = GlobalAlert()
    let persistenceController = PersistenceController.shared
    
    // MARK: --- State: Tracks Global UI states between NavigatorView, CentralView and InspectorView
    @State private var uiState = UIState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject( gGlobalAlert )
                .environment( uiState )
        }
    }
}
