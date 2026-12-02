//
//  GuessResult.swift
//  BLE_HitAndBlow
//
//  Created by 太田啓夢 on 2026/10/25.
//

struct GuessResult: Equatable {
    let hit: Int
    let blow: Int
}

extension GuessResult: Codable {}
