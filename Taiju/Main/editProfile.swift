//
//  editProfile.swift
//  Taiju
//
//  Created by Alan Mecheraf on 04/08/2025.
//

import SwiftUI

enum Field {
    case firstName
    case lastName
    case emailAddress
}

struct EditProfileView:View {
    @Binding var profile:User
    @State var bool:Bool = true
    @FocusState var focusField:Field?
    let errorSnack:SnackBarStyle = SnackBarStyle(bgColor: .gray, txtColor: .red, icon: "crossmark", iconColor: .red)
    
    var body: some View {
        VStack {
            Form {
                Section(LocalizedStringKey("mainInfos")) {
                    Group {
                        TextField(LocalizedStringKey("firstname"), text: $profile.firstname)
                            .focused($focusField, equals: .firstName)
                            .submitLabel(.next)
                        TextField(LocalizedStringKey("lastname"), text: $profile.lastname)
                            .focused($focusField, equals: .lastName)
                            .submitLabel(.next)
                        TextField(LocalizedStringKey("email"), text: $profile.mail)
                            .focused($focusField, equals: .emailAddress)
                            .submitLabel(.done)
                        HStack{
                            Spacer()
                            Picker("", selection: $profile.height.cm) {
                                ForEach(0...220, id: \.self) {
                                    Text("\($0)")
                                }
                            }
                            .pickerStyle(WheelPickerStyle())
                            .frame(width: 150, height:150)
                            Text(LocalizedStringKey("cm"))
                            Spacer()
                        }
                    }
                    .onSubmit {
                        switch focusField {
                        case .firstName:
                            focusField = .lastName
                        case .lastName:
                            focusField = .emailAddress
                        default:
                            focusField = nil
                        }
                    }
                } 
                Section(LocalizedStringKey("goalWeight")) {
                    VStack {
                        WeightPickerView2(weightSystem: "kg", goalWeight: $profile.goalWeight.weight)
                            .frame(height: 150)
                        
                        DatePicker(LocalizedStringKey("date"), selection: $profile.goalWeight.date, in: Date.now..., displayedComponents: .date)
                    }
                }
               
            }
            NavigationLink(destination: ContentView()){
                Button{
                    print("hi")
                    saveUser(user: profile)
                } label : {
                    Text(LocalizedStringKey("saveProfile"))
                }
            }
            
            Button{
                print(getUser())
            } label : {
                Text(LocalizedStringKey("printProfile"))
            }
        }
    }
}


#Preview {
    ContentView()
}
