//
//  weightService.swift
//  Taiju
//
//  Created by Alan Mecheraf on 01/08/2025.
//

import Foundation

func getWeightDatas() -> [weightDateModel]{
    let defaults = UserDefaults.standard
    if let data = defaults.object(forKey: "userWeightDatas") as? Data {
        let decoder = JSONDecoder()
        if let savedData = try? decoder.decode([weightDateModel].self, from: data) {
            return savedData
        }
    }
    return []
}

func saveWeightDatas(weightDatas: [weightDateModel]) {
    let encoder = JSONEncoder()
    if let encoded = try? encoder.encode(weightDatas) {
        UserDefaults.standard.set(encoded, forKey: "userWeightDatas")
    }
}

func appendWeightData(weightForm: weightDateModel) -> [weightDateModel] {
    var weightDatas: [weightDateModel] = getWeightDatas()
    if(weightDatas.isEmpty){
        weightDatas.append(weightForm)
    } else {
        var index = weightDatas.count - 1
        while(index >= 0){
            if(weightDatas[index].date == weightForm.date){
                weightDatas[index].weight = weightForm.weight
                index -= weightDatas.count
            }
            else if(weightDatas[index].date < weightForm.date){
                weightDatas.insert(weightForm, at: index + 1)
                index -= weightDatas.count
            }
            else if(index == 0 && weightDatas[index].date > weightForm.date){
                weightDatas.insert(weightForm, at: index)
                index -= weightDatas.count
            }
            index -= 1
        }
    }
    return weightDatas
}

func addWeightData(weightForm: weightDateModel) {
    let weightDatas: [weightDateModel] = appendWeightData(weightForm: weightForm)
    saveWeightDatas(weightDatas: weightDatas)
}

func maxWeight(weightDatas: [weightDateModel]) -> Double {
    var maxWeight: Double = weightDatas[0].weight
    weightDatas.forEach { (weightData) in
        if weightData.weight > maxWeight {
            maxWeight = weightData.weight
        }
    }
    return maxWeight
}

func minWeight(weightDatas: [weightDateModel]) -> Double {
    var minWeight: Double = weightDatas[0].weight
    weightDatas.forEach { (weightData) in
        if weightData.weight < minWeight {
            minWeight = weightData.weight
        }
    }
    return minWeight
}

func currentWeight(weightDatas: [weightDateModel]) -> Double {
    return weightDatas.count == 0 ? 0 : weightDatas.last!.weight
}
