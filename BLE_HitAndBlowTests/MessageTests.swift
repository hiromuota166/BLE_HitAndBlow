//
//  MessageTests.swift
//  BLE_HitAndBlow
//
//  Created by 太田啓夢 on 2026/11/30.
//

import Foundation
import Testing
@testable import BLE_HitAndBlow

struct MessageTests {
    @Test("GuessResult を JSON にして戻すと同じになる")
    func guessResultRoundTrip() throws {
        let original = GuessResult(hit: 1, blow: 2)
        let data = try JSONEncoder().encode(original)
        print(String(data: data, encoding: .utf8)!)  // どんな JSON になったか見てみる
        let decoded = try JSONDecoder().decode(GuessResult.self, from: data)
        #expect(decoded == original)
    }
    
    @Test("JSON から GuessResult に戻すと同じになる")
    func jsonToGuessResult() throws {
        let resultJson = """
        {
          "hit": 3,
          "blow": 0
        }
        """
        
        let jsonData: Data = try #require(resultJson.data(using: .utf8))
        let decoded = try JSONDecoder().decode(GuessResult.self, from: jsonData)
        #expect(decoded == GuessResult(hit: 3, blow: 0))
    }
}
