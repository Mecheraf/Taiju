//
//  mainInfos.swift
//  Taiju
//
//  Created by Alan Mecheraf on 29/07/2025.
//

import SwiftUI

struct MainInfos: View {
    @State var weightModel: WeightModel = WeightModel()
    @State var profile: User = getUser()
    
    var body: some View {
        VStack (spacing: 16){
            headProfileView(profile: $profile)
            .padding(.trailing, 20)
            
            VStack(alignment: .center, spacing: 60) {
                WeightInfosView(profile:profile)
                Divider()
                StatsView(profile: profile)
                    .frame(height: 50)
                Divider()
                NavigationLink {
                    EntryForm(weightForm: weightDateModel(weight: profile.currentWeight.weight, date: Date.now))
                } label : {
                    designButton(icon:"scalemass", text: NSLocalizedString("enterWeight", comment: ""))
                }
            }
            .frame(maxHeight: .infinity)
            .border(Color.gray, width: 1)
            .cornerRadius(5)
            Button(action: {
                print(profile)
            }) {
                Text(LocalizedStringKey("print"))
            }
        }
        .padding(.top, 30)
        .padding([.leading, .trailing], 15)
    }
    
}

struct headProfileView:View {
    @Binding var profile: User

    var body: some View {
        HStack{
            Spacer()
            NavigationLink {
                ProfileView(profile: $profile)
            } label: {
                Image(systemName: "person.circle")
                    .resizable()
                    .foregroundColor(.blue)
                    .frame(width: 30, height: 30)
            }
        }
    }
}

struct designButton:View {
    @State var icon:String
    @State var text:String

    var body : some View {
        VStack(spacing: 6) {
            if(icon.count > 0){
                Image(systemName: icon)
            }
            Text(text)
        }
        .padding([.top, .bottom], 5)
        .frame(maxWidth: 180)
        .background(Color.lightGray)
        .cornerRadius(5) /// make the background rounded
        .overlay( /// apply a rounded border
            RoundedRectangle(cornerRadius: 5)
                .stroke(Color.lightGray, lineWidth: 2)
        )
    }
}

#Preview {
    MainInfos()
}
