//
//  MainTabView.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//


import SwiftUI
import Charts

// MARK: - App Entry / Tab View
struct MainTabView: View {
    @StateObject var vm = MarketViewModel()
    
    var body: some View {
        TabView {
            NavigationStack {
                DashboardView(vm: vm)
            }
            .tabItem { Label("Market", systemImage: "chart.line.uptrend.xyaxis") }
            
            NavigationStack {
                PortfolioView(vm: vm)
            }
            .tabItem { Label("Portfolio", systemImage: "briefcase.fill") }
            
            NavigationStack {
                SettingsView()
            }
            .tabItem { Label("Settings", systemImage: "gear") }
        }
        .task { await vm.loadMarket() }
    }
}
