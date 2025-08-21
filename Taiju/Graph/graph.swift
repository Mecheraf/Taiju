//
//  graph.swift
//  Taiju
//
//  Created by Alan Mecheraf on 04/08/2025.
//

import SwiftUI
import Charts

struct GraphView:View {
    let weightDatas: [weightDateModel] = getWeightDatas()
    
    var body: some View {
        GroupBox(label: Text(LocalizedStringKey("weightInfos"))) {
            Chart(Array(weightDatas.enumerated()), id: \.offset) { index, weightInfos in
                LineMark(x: .value("Date", weightInfos.date, unit: .day),
                         y: .value("Weight", weightInfos.weight)
                )
                .symbol {
                    Circle()
                        .fill()
                        .frame(width: 8)
                }
            }
                            .chartYAxisLabel(position: .trailing, alignment: .center) {
                Text(LocalizedStringKey("weight"))
            }
            .chartXAxisLabel(position: .bottom, alignment: .center) {
                Text(LocalizedStringKey("date"))
            }
            .padding()
        }
    }
}
