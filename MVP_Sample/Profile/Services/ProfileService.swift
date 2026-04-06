//
//  ProfileService.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

// MARK: - Profile Service Protocol
protocol ProfileServiceProtocol {
    func getProfile(completion: @escaping (Profile) -> Void)
    func logout()
}

// MARK: - Profile Service Implementation
class ProfileService: ProfileServiceProtocol {

    private let networkService: NetworkServiceProtocol

    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }

    func getProfile(completion: @escaping (Profile) -> Void) {
        // In real app, fetch from API or local storage
        // Example: networkService.request("/profile") { ... }
        
        // For now, return mock data
        let profile = Profile(
            userName: "admin",
            email: "admin@example.com",
            avatarURL: nil
        )
        completion(profile)
    }
    
    func logout() {
        // Clear tokens, user data, etc.
        print("ProfileService: User logged out")
    }
}
