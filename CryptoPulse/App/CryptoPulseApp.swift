//
//  CryptoPulseApp.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//

import SwiftUI

@main
struct CryptoPulseApp: App {
    @AppStorage("isDarkMode") private var isDarkMode = true
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }
}
