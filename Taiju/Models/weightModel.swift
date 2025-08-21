//
//  weightModel.swift
//  Taiju
//
//  Created by Alan Mecheraf on 31/07/2025.
//

import Foundation

struct WeightModel: Codable, Equatable {
    var defaultKilo:Int
    var defaultGrams:Int
    
    init(defaultKilo: Int = 78, defaultGrams: Int = 6) {
        self.defaultKilo = defaultKilo
        self.defaultGrams = defaultGrams
    }
}

struct weightDateModel: Codable {
    var weight: Double
    var date: Date
    
    init(weight:Double = 75.0, date:Date = Date.now) {
        self.weight = weight
        self.date = date
    }
}
