////
////  DetailView.swift
////  CryptoPulse
////
////  Created by Hamza Javaid on 25/02/2026.
////
//import Foundation
//import SwiftUI
//import Charts
//
//struct DetailView: View {
//    let coin: Coin
//    @ObservedObject var vm: MarketViewModel
//    
//    var body: some View {
//        VStack {
//            Text("Live \(coin.symbol) Price")
//                .font(.title2).bold()
//            
//            let currentPrice = vm.chartData.last?.price ?? coin.current_price
//            Text("$\(currentPrice, specifier: "%.2f")")
//                .font(.largeTitle)
//                .monospacedDigit()
//            
//            Chart(vm.historicalData) {
//                LineMark(
//                    x: .value("Time", $0.timestamp),
//                    y: .value("Price", $0.price)
//                )
//                .interpolationMethod(.catmullRom)
//                .foregroundStyle(.blue)
//                
//                AreaMark(
//                    x: .value("Time", $0.timestamp),
//                    y: .value("Price", $0.price)
//                )
//                .foregroundStyle(.blue.opacity(0.1))
//            }
//            .frame(height: 300)
//            .padding()
//            // Ensure the Y-axis zooms in on the price
//            .chartYScale(domain: .automatic(includesZero: false))
//            
//            Spacer()
//        }
//        .padding()
//        .task {
//            // This starts the real-time engine when the screen appears
//            vm.observePrices(for: coin.id)
//        }
//    }
//}
