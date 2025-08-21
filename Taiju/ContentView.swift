//
//  ContentView.swift
//  Taiju
//
//  Created by Alan Mecheraf on 13/08/2025.
//

import SwiftUI
import SwiftData

@available(iOS 16.0, *)
struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @State var selectedTab:FooterSelection = .main
    @State var profile :User = getUser()
    @State var weightModel: WeightModel = .init()
    @State var bool: Bool = false

    var body: some View {
        NavigationView {
            if (!bool) {
                EditProfileView(profile: $profile)
            } else {
                switch selectedTab {
                case .main:
                    MainInfos()
                case .graph:
                    GraphView()
                case .table:
                    TableView()
                case .settings:
                    SettingsView()
                }
            }
        }
        .onAppear(){
            bool = profile.firstname != "" ? true : false
        }
        
        Spacer()
        FooterView(selectedTab: $selectedTab)
    }
}


#Preview {
    ContentView()
}
