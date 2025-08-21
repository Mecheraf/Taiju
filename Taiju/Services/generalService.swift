//
//  generalService.swift
//  Taiju
//
//  Created by Alan Mecheraf on 02/08/2025.
//

import Foundation
import SwiftUI

func printAllUserDefaults() {
    UserDefaults.standard.dictionaryRepresentation().forEach { key, value in
        print("\(key): \(value)")
    }
}


struct HideableTextField: TextFieldStyle {
    @FocusState var isFocused: Bool
    
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .focused($isFocused)
            .toolbar {
                if (isFocused) {
                    ToolbarItem(placement: .keyboard) {
                        HStack {
                            Spacer()
                            Divider()
                            Button {
                                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                            } label: {
                                Image(systemName: "keyboard.chevron.compact.down")
                            }
                        }
                    }
                }
            }
    }
}
