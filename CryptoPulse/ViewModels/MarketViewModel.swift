//
//  MarketViewModel.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//
import Foundation
import SwiftUI
import Combine

@MainActor
class MarketViewModel: ObservableObject {
    @Published var coins: [Coin] = []
    @Published var chartData: [PricePoint] = []
    @Published var isRefreshing = false
    
    private let service = CoinService()
    private var streamTask: Task<Void, Never>?
    
    func loadMarket() async {
        isRefreshing = true
        defer { isRefreshing = false }
        do {
            self.coins = try await service.fetchMarketData()
            startGlobalLiveUpdates() // Start streaming for all right away
        } catch {
            print("Fetch failed: \(error)")
        }
    }
    
    func startGlobalLiveUpdates() {
        streamTask?.cancel()
        
        streamTask = Task {
            await withTaskGroup(of: Void.self) { group in
                for coin in coins {
                    group.addTask {
                        for await priceDiff in await self.service.streamLivePrice(for: coin.name) {
                            await self.updateCoinPrice(id: coin.id, priceDiff: priceDiff)
                        }
                    }
                }
            }
        }
    }
    
    private var selectedCoinId: String? = nil
    
    private func updateCoinPrice(id: String, priceDiff: Double) {
        if let index = self.coins.firstIndex(where: { $0.id == id }) {
            let oldCoin = self.coins[index]
            let newPrice = oldCoin.current_price + priceDiff
            
            self.coins[index] = Coin(
                id: oldCoin.id, symbol: oldCoin.symbol, name: oldCoin.name,
                current_price: newPrice,
                price_change_percentage_24h: oldCoin.price_change_percentage_24h,
                sparkline_in_7d: oldCoin.sparkline_in_7d
            )
            
            // Sync chart data exactly with the list data if this coin is selected
            if id == selectedCoinId {
                let newPoint = PricePoint(date: Date(), price: newPrice)
                self.chartData.append(newPoint)
                if self.chartData.count > 50 { self.chartData.removeFirst() }
            }
        }
    }
    
    func startLiveUpdates(for coin: Coin) {
        selectedCoinId = coin.id
        
        // Setup initial 7-day sparkline data
        let startingPrices = coin.sparkline_in_7d?.price ?? []
        chartData = startingPrices.enumerated().map { index, price in
            PricePoint(date: Date().addingTimeInterval(Double(-index * 3600)), price: price)
        }.reversed()
        
        // Ensure the absolute latest point exactly matches current_price on load
        if chartData.last?.price != coin.current_price {
            chartData.append(PricePoint(date: Date(), price: coin.current_price))
        }
    }
    
    func stopUpdates() {
        selectedCoinId = nil
    }
}

