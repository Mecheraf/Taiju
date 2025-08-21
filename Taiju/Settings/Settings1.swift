//
//  Settings1.swift
//  Taiju
//
//  Created by Alan Mecheraf on 31/07/2025.
//

import SwiftUI

class SettingsHandler {
    
    struct SettingsBundleKeys {
        
        static let name = "name_preference"
        static let font = "font_preference"
        static let reset = "reset_preference"
        static let version = "version_preference"
        static let build = "build_preference"
        static let color = "color_preference"
        static let background = "background_color"


    }
    
    class func setVersionAndBuildNumber() {
        let version: String = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as! String
        UserDefaults.standard.set(version, forKey: SettingsBundleKeys.version)
        let build: String = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as! String
        UserDefaults.standard.set(build, forKey: SettingsBundleKeys.build)
    }
    
    class func resetTheAppData() {
        
        let isResetReq = UserDefaults.standard.bool(forKey: SettingsBundleKeys.reset)
        
        if isResetReq {
            print("APP's data reset successful")
        } else {
            print("APP's data reset unsuccessful")
        }
    }
   
}
