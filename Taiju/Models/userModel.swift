//
//  userModel.swift
//  Taiju
//
//  Created by Alan Mecheraf on 31/07/2025.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int?
    var firstname: String = ""
    var lastname: String = ""
    var mail: String = ""
    var birthdate: Date = Date()
    var height: heightModel
    var startingWeight: weightDateModel
    var currentWeight: weightDateModel
    var goalWeight: weightDateModel
    var weightHistory:[weightDateModel]
    
    init(id:Int = 0, firstname:String, lastname:String = "", birthdate:Date = Date(), mail:String = "", height:heightModel = heightModel(), startingWeight:weightDateModel = weightDateModel(), currentWeight:weightDateModel = weightDateModel(), goalWeight:weightDateModel = weightDateModel(), weightHistory:[weightDateModel] = []){
        self.id = id
        self.firstname = firstname
        self.lastname = lastname
        self.birthdate = birthdate
        self.mail = mail
        self.height = height
        self.startingWeight = startingWeight
        self.currentWeight = currentWeight
        self.goalWeight = goalWeight
        self.weightHistory = weightHistory
    }
}

struct heightModel: Codable {
    var cm: Int
    var inch:Double
    
    init(cm: Int = 170, inch: Double = 5.5) {
        self.cm = cm
        self.inch = inch
    }
}
