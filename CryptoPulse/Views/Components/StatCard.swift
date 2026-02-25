//
//  StatCard.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//
import SwiftUI

// Reusable Components
struct StatCard: View {
    let title: String; let value: String; let color: Color
    var body: some View {
        VStack(alignment: .leading) {
            Text(title).font(.caption).foregroundColor(.secondary)
            Text(value).font(.headline).foregroundColor(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding().background(Color.gray.opacity(0.1)).cornerRadius(10)
    }
}
