//
//  Stats.swift
//  Taiju
//
//  Created by Alan Mecheraf on 20/08/2025.
//

import SwiftUI

struct StatsView: View {
    @State var profile:User = getUser()
    let weightDatas: [weightDateModel] = getWeightDatas()
    
    
    var body: some View {
        let count = weightDatas.count
        let done = count > 0 ? String(format: "%.1f", (profile.currentWeight.weight - profile.startingWeight.weight)) : "--"
        let tbd = count > 0 ? String(format: "%.1f", (profile.goalWeight.weight - profile.currentWeight.weight)) : "--"
       
        HStack {
            let text:String = profile.currentWeight.weight - profile.startingWeight.weight > 0 ? "weightTaken" : "weightLost"
            HStack {
                Text(NSLocalizedString(text, comment: "") + " : " + done)
            }
            Divider()
            HStack {
                Text(NSLocalizedString("TBD", comment: "") + " : " + tbd)
            }
        }
        .frame(maxHeight: 50)
    }
}

#Preview {
    StatsView()
}
