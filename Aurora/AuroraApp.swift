//
//  AuroraApp.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//

import SwiftUI

@main
struct AuroraApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear{
                    AuroraWindow.configure()
                }
        }
    }
}
