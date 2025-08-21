//
//  profile.swift
//  Taiju
//
//  Created by Alan Mecheraf on 04/08/2025.
//

import SwiftUI

struct ProfileView:View {
    @Binding var profile:User 
    
    var body: some View {
        VStack {
            List {
                HStack{
                    Text("\(profile.firstname)")
                    Text("\(profile.lastname)")
                }
                Text("\(NSLocalizedString("currentWeight", comment: "")) : \(currentWeight(weightDatas: getWeightDatas()).rounded(toPlaces: 1))")
                Text("\(NSLocalizedString("goalWeight", comment: "")) : \(profile.goalWeight.weight.rounded(toPlaces: 1))")
            }
        }
        .toolbar{
            NavigationLink {
                EditProfileView(profile: $profile)
            } label: {
                Text(LocalizedStringKey("editProfile"))
            }
        }
    }
}

#Preview {
    ContentView()
}

