//
//  weightInfos.swift
//  Taiju
//
//  Created by Alan Mecheraf on 16/08/2025.
//

import SwiftUI

struct WeightInfosView:View {
    @State var profile:User = User(firstname: "")
    @State var allWeights: [weightDateModel] = getWeightDatas()
    
    var body: some View {
        HStack (spacing: 40){
            startEndWeight(title: NSLocalizedString("startWeight", comment: ""), weight: allWeights.first?.weight ?? 0)
            ActualWeight(actualWeight: profile.currentWeight.weight)
            startEndWeight(title: NSLocalizedString("goalWeight", comment: ""), weight: profile.goalWeight.weight)
        }
        .padding([.leading, .trailing], 20)
    }
}

struct ActualWeight : View {
    @State var actualWeight: Double = 0
    
    var body: some View {
        let weightText = actualWeight == 0 ? "--" : String(format: "%.1f", actualWeight)
        VStack{
            Text("Now")
            Text(weightText + " kg")
        }
        .contentShape(Circle())
        .frame(width: 110, height: 110)
        .overlay(
            Circle()
                .stroke(.blue, lineWidth: 2)
                .padding(1)
                .background(
                    Circle()
                        .foregroundStyle(.clear)
                        .opacity(0.5)
                )
        )
    }
}

struct startEndWeight : View {
    @State var title : String = ""
    @State var weight: Double = 0
    
    var body: some View {
        VStack{
            Text(title)
                .font(.system(size: 15, weight: .heavy))
                .padding(.bottom, 5)
            if(weight == 0){
                Text("--")
            } else {
                Text(String(weight) + " kg")
            }
        }
    }
}

#Preview {
    WeightInfosView()
}
