//
//  footerView.swift
//  Taiju
//
//  Created by Alan Mecheraf on 29/07/2025.
//

import SwiftUI
import Foundation

struct FooterView: View {
    @Binding var selectedTab:FooterSelection
    
    var body: some View {
        HStack {
            Button {
                selectedTab = .main
            } label: {
                footerButtonStyle(image: "person.fill", text: LocalizedStringKey("main"), isActive: selectedTab == .main)
            }
            
            Button {
                selectedTab = .graph
            } label: {
                footerButtonStyle(image: "chart.dots.scatter", text: LocalizedStringKey("graph"), isActive: selectedTab == .graph)
            }
            
            Button {
                selectedTab = .table
            } label: {
                footerButtonStyle(image: "tablecells.badge.ellipsis", text: LocalizedStringKey("table"), isActive: selectedTab == .table)
            }
            
            Button {
                selectedTab = .settings
            } label: {
                footerButtonStyle(image: "gearshape.fill", text: LocalizedStringKey("settings"), isActive: selectedTab == .settings)
            }

        }
        .ignoresSafeArea(.keyboard)
        .frame(height: UIDevice.isPad ? 60 : 40)
    }
}

enum FooterSelection:Int, Codable {
    case main = 1
    case graph = 2
    case table = 3
    case settings = 4
}

struct footerButtonStyle: View {
    
    var image:String
    var text:LocalizedStringKey
    var isActive:Bool
    
    var body:some View {
        HStack {
            GeometryReader{
                geo in
                VStack(spacing: UIDevice.isPad ? 6 : 3){
                    Rectangle()
                        .frame(height: 0)
                    Image(systemName:image)
                        .resizable()
                        .frame(width: UIDevice.isPad ? 30 : 24,height: UIDevice.isPad ? 30 : 24)
                        .foregroundColor(isActive ? .blue : .gray)
                    Text(text)
                        .font(.caption)
                        .foregroundColor(isActive ? .blue : .gray)
                }
            }
        }
    }
}
