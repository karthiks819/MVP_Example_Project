//
//  LoginPresenter.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

class LoginPresenter: LoginPresenterProtocol {
    weak var view: LoginViewProtocol?
    var router: LoginRouter?
    
    var authService: AuthService?
    
    func viewDidLoad() {
        print("View Loaded")
    }

//    func login(username: String, password: String) {
//        // Simple validation (business logic)
//        if username.isEmpty || password.isEmpty {
//            view?.showError(message: "Please fill all fields")
//            return
//        }
//
//        if username == "admin" && password == "1234" {
////            view?.showWelcome(message: "Welcome \(username)")
//            router?.navigateToProfile()
//        } else {
//            view?.showError(message: "Invalid credentials")
//        }
//    }
    
    func login(username: String, password: String) {
        authService?.login(username: username, password: password) { [weak self] success in
            guard let self else {return}
            if success  {
                DispatchQueue.main.async {
                    self.router?.navigateToProfile()
                }
            }else {
                DispatchQueue.main.async {
                    self.view?.showError(message: "Invalid credentials")
                }
            }
        }
    }
}
