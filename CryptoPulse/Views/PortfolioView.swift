//
//  PortfolioView.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//
import SwiftUI


// MARK: - Screen 3: Portfolio
struct PortfolioView: View {
    @ObservedObject var vm: MarketViewModel
    
    var body: some View {
        List {
            Section("My Assets") {
                if vm.coins.count >= 2 {
                    LabeledContent(vm.coins[0].name, value: "1.24 \(vm.coins[0].symbol.uppercased())")
                    LabeledContent(vm.coins[1].name, value: "4.50 \(vm.coins[1].symbol.uppercased())")
                } else {
                    Text("Loading assets...")
                }
            }
            
            Section("Market Overview") {
                LabeledContent("Tracked Coins", value: "\(vm.coins.count)")
                LabeledContent("Network Status", value: "Connected").foregroundColor(.green)
            }
        }
        .navigationTitle("Portfolio")
    }
}
