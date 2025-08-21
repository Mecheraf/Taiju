//
//  Colors.swift
//  Taiju
//
//  Created by Alan Mecheraf on 20/08/2025.
//

import SwiftUI

extension Color {

    public static var lightGray: Color {
        return Color(UIColor(red: 248/255, green: 248/255, blue: 248/255, alpha: 1.0))
    }
    
    public static var Text: Color {
        var osTheme: UIUserInterfaceStyle {
            return UIScreen.main.traitCollection.userInterfaceStyle
        }
        
        return (osTheme == .dark ? Color(UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 1.0)) : Color(UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 1.0)) )
    }
    
}
