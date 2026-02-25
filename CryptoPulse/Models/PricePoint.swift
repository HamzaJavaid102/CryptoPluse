//
//  PricePoint.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//

import Foundation

struct PricePoint: Identifiable {
    let id = UUID()
    let date: Date
    let price: Double
}
