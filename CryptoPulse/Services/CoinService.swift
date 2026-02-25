//
//  NetworkError.swift
//  CryptoPulse
//
//  Created by Hamza Javaid on 25/02/2026.
//


import Foundation

enum NetworkError: Error {
    case invalidURL, requestFailed
}

actor CoinService {
    private let baseURL = "https://api.coingecko.com/api/v3"

    // 1. Using Async/Await for Real API fetching
    func fetchMarketData() async throws -> [Coin] {
        guard let url = URL(string: "\(baseURL)/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=20&page=1&sparkline=true") else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw NetworkError.requestFailed
        }
        
        return try JSONDecoder().decode([Coin].self, from: data)
    }

    // 2. AsyncStream for "Real-Time" simulation (Senior Pattern)
    func streamLivePrice(for id: String) -> AsyncStream<Double> {
        AsyncStream { continuation in
            let task = Task {
                while !Task.isCancelled {
                    try? await Task.sleep(nanoseconds: 2_000_000_000) // 2 seconds
                    let fluctuation = Double.random(in: -20...20)
                    continuation.yield(fluctuation)
                }
            }
            continuation.onTermination = { @Sendable _ in task.cancel() }
        }
    }
}