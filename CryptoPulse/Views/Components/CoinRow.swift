//
//  CoinRow.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//
import SwiftUI

struct CoinRow: View {
    let coin: Coin
    var body: some View {
        HStack {
            // Left side
            VStack(alignment: .leading, spacing: 4) {
                Text(coin.symbol.uppercased())
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.primary)
                Text(coin.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            // Right side
            VStack(alignment: .trailing, spacing: 4) {
                Text("$\(coin.current_price, specifier: "%.2f")")
                    .font(.system(.body, design: .monospaced))
                    .fontWeight(.medium)
                    .foregroundStyle(.primary)
                Text("\(coin.price_change_percentage_24h >= 0 ? "+" : "")\(coin.price_change_percentage_24h, specifier: "%.2f")%")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(coin.price_change_percentage_24h >= 0 ? .green : .red)
            }
        }
        .contentShape(Rectangle()) // ensure the whole row is tappable
    }
}
