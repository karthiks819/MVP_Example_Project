//
//  ProfileModels.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

// MARK: - Profile Model
struct Profile {
    let userName: String
    let email: String
    let avatarURL: String?
    
    init(userName: String, email: String = "", avatarURL: String? = nil) {
        self.userName = userName
        self.email = email
        self.avatarURL = avatarURL
    }
}

// MARK: - Profile Display Model (ViewModel for View)
struct ProfileDisplayModel {
    let displayName: String
    let displayEmail: String
    
    init(from profile: Profile) {
        self.displayName = profile.userName
        self.displayEmail = profile.email
    }
}
