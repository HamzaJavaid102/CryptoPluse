//
//  Coin.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//

import Foundation

struct Coin: Identifiable, Codable, Hashable {
    let id: String
    let symbol: String
    let name: String
    let current_price: Double
    let price_change_percentage_24h: Double
    let sparkline_in_7d: SparklineData?
    
    struct SparklineData: Codable, Hashable {
        let price: [Double]
    }
}
