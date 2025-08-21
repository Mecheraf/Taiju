//
//  TableRow.swift
//  Taiju
//
//  Created by Alan Mecheraf on 02/08/2025.
//

import SwiftUI

struct TableRow: View {
    @State var weightInfos: weightDateModel = .init(weight: 0, date: Date())
    let formatter = DateFormatter()


    var body: some View {
        HStack {
            Text(String(weightInfos.weight))
            Spacer()
            Text(weightInfos.date.formatted(.iso8601.day().month().year()))
        }
    }
}
