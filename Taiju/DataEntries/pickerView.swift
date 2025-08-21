//
//  pickerView.swift
//  Taiju
//
//  Created by Alan Mecheraf on 31/07/2025.
//

import SwiftUI

public struct pickerView:View {
    let title: String
    let range: ClosedRange<Int>
    let binding: Binding<Int>
    
    public var body: some View {
        Picker("", selection: binding) {
            ForEach(range, id: \.self) {
                Text("\($0)")
            }
        }
        .pickerStyle(InlinePickerStyle())
    }
}
