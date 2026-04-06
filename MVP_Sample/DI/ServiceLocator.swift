//
//  ServiceLocator.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

// MARK: - Service Locator (Simple Dependency Injection)
class ServiceLocator {
    
    static let shared = ServiceLocator()
    
    // MARK: - Services
    private var authService: AuthService?
    private var networkService: NetworkServiceProtocol?
    private var profileService: ProfileServiceProtocol?
    
    // MARK: - Initialization
    private init() {
        registerServices()
    }
    
    private func registerServices() {
        authService = AuthService()
        networkService = NetworkService()
        profileService = ProfileService(networkService: networkService!)
    }
    
    // MARK: - Resolve Services
    func resolveAuthService() -> AuthService {
        return authService!
    }
    
    func resolveNetworkService() -> NetworkServiceProtocol {
        return networkService!
    }
    
    func resolveProfileService() -> ProfileServiceProtocol {
        return profileService!
    }
    
    // MARK: - For Testing (Mock injection)
    func registerMockNetworkService(_ service: NetworkServiceProtocol) {
        networkService = service
    }
    
    func registerMockProfileService(_ service: ProfileServiceProtocol) {
        profileService = service
    }
    
    func reset() {
        registerServices()
    }
}

// MARK: - Dependency Injection Protocol
protocol Injectable {
    func inject(dependencies: ServiceLocator)
}
