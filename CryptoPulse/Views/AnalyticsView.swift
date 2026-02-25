//
//  AnalyticsView.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//


import SwiftUI
import Charts


// MARK: - Screen 2: Analytics (Real-Time Chart)
struct AnalyticsView: View {
    let coin: Coin
    @ObservedObject var vm: MarketViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            let firstPrice = vm.chartData.first?.price ?? coin.current_price
            let currentPrice = vm.chartData.last?.price ?? coin.current_price
            let diff = currentPrice - firstPrice
            let isPositive = diff >= 0
            let themeColor: Color = isPositive ? .green : .pink
            
            VStack(alignment: .leading) {
                Text(coin.name).font(.title3).foregroundColor(.secondary)
                Text("$\(currentPrice, specifier: "%.2f")")
                    .font(.system(size: 40, weight: .bold, design: .monospaced))
                    .foregroundColor(themeColor)
                    .contentTransition(.numericText())
                
                Text("\(isPositive ? "+" : "")\(diff, specifier: "%.2f") (\((diff / firstPrice) * 100, specifier: "%.2f")%)")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(isPositive ? .green : .pink)
            }
            .padding(.horizontal)

            
            Chart {
                ForEach(vm.chartData) { point in
                    LineMark(
                        x: .value("Date", point.date),
                        y: .value("Price", point.price)
                    )
                    .foregroundStyle(themeColor.gradient)
                    .lineStyle(StrokeStyle(lineWidth: 3))
                    .interpolationMethod(.catmullRom)
                    
                    AreaMark(
                        x: .value("Date", point.date),
                        y: .value("Price", point.price)
                    )
                    .foregroundStyle(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                themeColor.opacity(0.4),
                                .clear
                            ]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                }
            }
            .frame(height: 300)
            .chartYScale(domain: .automatic(includesZero: false))
            .chartXAxis(.hidden)
            .chartYAxis {
                AxisMarks(position: .trailing) { _ in
                    AxisValueLabel() // Removes grid lines, leaves only the labels
                }
            }
            .padding()

            Spacer()
        }
        .navigationTitle(coin.symbol.uppercased())
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { vm.startLiveUpdates(for: coin) }
        .onDisappear { vm.stopUpdates() }
    }
}
