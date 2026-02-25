//
//  DashboardView.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//


import SwiftUI
import Charts

struct DashboardView: View {
    @ObservedObject var vm: MarketViewModel
    
    var body: some View {
        List(vm.coins) { coin in
            NavigationLink(value: coin) {
                CoinRow(coin: coin)
                    .padding(.vertical, 4)
            }
            .listRowBackground(Color.clear)
            .listRowSeparatorTint(.gray.opacity(0.3))
        }
        .listStyle(.plain)
        .navigationTitle("Crypto Pulse")
        .refreshable { await vm.loadMarket() }
        .navigationDestination(for: Coin.self) { coin in
            AnalyticsView(coin: coin, vm: vm)
        }
    }
}
