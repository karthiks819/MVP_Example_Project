//
//  AuthService.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//
import Foundation

class AuthService {

    func login(username: String, password: String, completion: @escaping (Bool) -> Void) {

        // Simulate API call
        DispatchQueue.global().asyncAfter(deadline: .now() + 1) {
            
            if (username == "admin" && password == "1234") {
                completion(true)
            }else {
                completion(false)
            }
        }
    }
}
