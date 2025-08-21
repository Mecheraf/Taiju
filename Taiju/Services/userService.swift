//
//  userService.swift
//  Taiju
//
//  Created by Alan Mecheraf on 04/08/2025.
//

import Foundation

func getUser() -> User {

    let defaults = UserDefaults.standard
    if let data = defaults.object(forKey: "userWeightInfos") as? Data {
        let decoder = JSONDecoder()
        if var savedData = try? decoder.decode(User.self, from: data) {
            savedData.currentWeight.weight = currentWeight(weightDatas: getWeightDatas())
            return savedData
        }
    }
    return User(firstname: "")
}

func saveUser(user: User) {
    let userDefaults = UserDefaults.standard
    if let data = try? JSONEncoder().encode(user) {
        userDefaults.set(data, forKey: "userWeightInfos")
    }
}
