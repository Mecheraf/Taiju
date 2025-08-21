//
//  Settings.swift
//  Taiju
//
//  Created by Alan Mecheraf on 30/07/2025.
//

import SwiftUI



public struct SettingsView: View {
    let background = UserDefaults.standard.string(forKey: SettingsHandler.SettingsBundleKeys.background)
    let UserDefault = UserDefaults.standard.string
    let one = UserDefaults.standard.string(forKey: "background_color")
    let two = UserDefaults.standard.bool(forKey: "font")
    @State var alertVisible: Bool = false

    public var body: some View {
        
        VStack {
            Text(background ?? NSLocalizedString("noBackground", comment: ""))
            Button {
                print("Background is :", one ?? "None")
                print("Font is :", two)
            } label: {
                designButton(icon:"", text: NSLocalizedString("printUserDefault", comment: ""))
            }
            
            Button {
                alertVisible = true
            } label: {
                Text("Go to settings")
            }
        }
        .alert(isPresented: $alertVisible) {
             Alert (title: Text("You'll be redirect to settings"),
                    message: Text("Go to Settings?"),
                    primaryButton: .default(Text("Settings"), action: {
                        UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
                    }),
                    secondaryButton: .default(Text("Cancel")))
                }
        .onAppear(){
            printAllUserDefaults()
        }
    }
}

func registerDefaultsFromSettingsBundle()
{
    let settingsUrl = Bundle.main.url(forResource: "Settings", withExtension: "bundle")!.appendingPathComponent("Root.plist")
    let settingsPlist = NSDictionary(contentsOf:settingsUrl)!
    let preferences = settingsPlist["PreferenceSpecifiers"] as! [NSDictionary]
    
    var defaultsToRegister = Dictionary<String, Any>()
    
    for preference in preferences {
        guard let key = preference["Key"] as? String else {
            NSLog("Key not found")
            continue
        }
        defaultsToRegister[key] = preference["DefaultValue"]
    }
    UserDefaults.standard.register(defaults: defaultsToRegister)
}

#Preview {
    SettingsView()
}
