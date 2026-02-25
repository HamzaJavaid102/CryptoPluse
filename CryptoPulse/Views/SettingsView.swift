//
//  SettingsView.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//
import SwiftUI

// MARK: - Screen 4: Settings
struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    var body: some View {
        Form {
            Section("Preferences") {
                Toggle("Dark Mode", isOn: $isDarkMode)
            }
            Section("About") {
                LabeledContent("Version", value: "1.0 (Portfolio)")
                LabeledContent("Architecture", value: "Concurrency / MVVM")
            }
        }
        .navigationTitle("Settings")
    }
}
