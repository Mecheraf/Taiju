//
//  entryForm.swift
//  Taiju
//
//  Created by Alan Mecheraf on 31/07/2025.
//

import SwiftUI

public struct EntryForm: View {
    @State var weightForm: weightDateModel = weightDateModel(weight: 75, date: Date.now)
    var userDefaults: UserDefaults = UserDefaults.standard


    
    public var body: some View {
        VStack(spacing: 10){
            dateEntry(date: $weightForm.date)
            WeightPickerView2(weightSystem: "kg", goalWeight: $weightForm.weight)
            Spacer()
            Button(action: {
                print(weightForm)
            }) {
                Text(LocalizedStringKey("print"))
            }
            Button {
                addWeightData(weightForm: weightForm)
            } label: {
                designButton(icon: "cloud.fill", text: NSLocalizedString("save", comment: ""))
            }
        }
    }
}

#Preview {
    EntryForm()
}
