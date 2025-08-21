//
//  multiPicker.swift
//  Taiju
//
//  Created by Alan Mecheraf on 31/07/2025.
//

import SwiftUI

struct WeightPickerView: View {
    let weightSystem:String
    @Binding var model: WeightModel
    
    let kilogramsRange = 20...500
    let gramsRange = 0...9

    var body: some View {
        HStack(spacing: 2) {
            pickerView(title: "kg",
                       range: kilogramsRange,
                       binding: $model.defaultKilo)
            pickerView(title: "g",
                       range: gramsRange,
                       binding: $model.defaultGrams)
            Text(weightSystem)
        }
        .frame(maxWidth: 120, maxHeight: 150)
    }
}

struct WeightPickerView2: View {
    let weightSystem:String
    @Binding var goalWeight: Double

    let kilogramsRange = 20...500
    let gramsRange = 0...9
    
    @State var model:WeightModel = WeightModel()

    var body: some View {
                
        HStack(spacing: 2) {
            Picker("", selection: $model.defaultKilo) {
                ForEach(kilogramsRange, id: \.self) {
                    Text("\($0)")
                }
            }
            .pickerStyle(.wheel)
            Picker("", selection: $model.defaultGrams) {
                ForEach(gramsRange, id: \.self) {
                    Text("\($0)")
                }
            }
            .pickerStyle(.wheel)
            .onChange(of: model) {
                goalWeight = Double(model.defaultKilo) + Double(model.defaultGrams)/10
            }
            Button {
                print(goalWeight)
                
            } label : {
                Text(weightSystem)
            }
        }
        .frame(maxWidth: 180, maxHeight: 150)
        .onAppear() {
            if(goalWeight == 0) {
                model.defaultKilo = 75
                model.defaultGrams = 0
            } else {
                model.defaultKilo = Int(goalWeight)
                model.defaultGrams = Int((Int(goalWeight*10) - Int(goalWeight)*10))
            }
        }

    }
}



#Preview {
    ContentView()
}
