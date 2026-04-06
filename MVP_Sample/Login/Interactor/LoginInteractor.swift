//
//  LoginInteractor.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

// MARK: - Interactor Protocol (Clean Architecture + MVP variant)
protocol LoginInteractorProtocol {
    func executeLogin(username: String, password: String, completion: @escaping (Bool) -> Void)
}

// MARK: - Interactor Implementation
class LoginInteractor: LoginInteractorProtocol {
    
    private let authService: AuthService
    private let networkService: NetworkServiceProtocol
    
    init(authService: AuthService, networkService: NetworkServiceProtocol) {
        self.authService = authService
        self.networkService = networkService
    }
    
    func executeLogin(username: String, password: String, completion: @escaping (Bool) -> Void) {
        // Business logic layer - can combine multiple services
        // Example: Validate, then call network, then store locally
        
        // For now, using auth service
        authService.login(username: username, password: password, completion: completion)
        
        // In real app, you might:
        // 1. Validate input
        // 2. Call network service
        // 3. Save to local storage
        // 4. Return result
    }
}
