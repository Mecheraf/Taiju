//
//  TableView.swift
//  Taiju
//
//  Created by Alan Mecheraf on 02/08/2025.
//

import SwiftUI

struct TableView: View {
    @State var weightDatas: [weightDateModel] = getWeightDatas()
    var body: some View {
        VStack{
            List {
                ForEach(Array(weightDatas.enumerated()), id:\.offset){ index, weightInfos in
                    TableRow(weightInfos: weightInfos)
                }
                .onDelete(perform: delete)
            }
        }
    }
    
    
    func delete(at offsets: IndexSet) {
        weightDatas.remove(atOffsets: offsets)
        saveWeightDatas(weightDatas: weightDatas)
    }
}
