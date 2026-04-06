//
//  ProfileContracts.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

protocol ProfileViewProtocol: AnyObject {
    func popToLoginVC()
    func display(profile: ProfileDisplayModel)
}


protocol ProfilePresenterProtocol: AnyObject {
    func dismissToLogin()
    func viewDidLoad()
}

// For Router reference in Presenter
protocol ProfileRouterProtocol: AnyObject {
    func navigateToLogin()
}
