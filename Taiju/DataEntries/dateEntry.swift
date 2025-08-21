//
//  dateEntry.swift
//  Taiju
//
//  Created by Alan Mecheraf on 01/08/2025.
//

import SwiftUI

struct dateEntry:View {
    @Binding var date: Date

    var body: some View {
        HStack {
            DatePicker("Date", selection: $date, in: ...Date.now, displayedComponents: .date)
        }
        .frame(width: 200, height: 50)
    }
}

#Preview {
    struct Preview: View {
        @State var date: Date = Date()
        var body: some View {
            dateEntry(date: $date)
        }
    }
    return Preview()
}
