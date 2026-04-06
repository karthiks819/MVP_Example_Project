//
//  LoginContracts.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation
    // View → what Presenter can call
protocol LoginViewProtocol: AnyObject {
    func showWelcome(message: String)
    func showError(message: String)
}

    // Presenter → what View can call
protocol LoginPresenterProtocol: AnyObject {
    func login(username: String, password: String)
    func viewDidLoad()
}





