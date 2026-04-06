//
//  ProfileRouter.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import UIKit

class ProfileRouter: ProfileRouterProtocol {
    
    weak var viewController: UIViewController?
    
    static func createModule() -> UIViewController {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let view = storyboard.instantiateViewController(withIdentifier: "ProfileViewController") as! ProfileViewController
        
        let presenter = ProfilePresenter()
        let router = ProfileRouter()
        
        // Using ServiceLocator to resolve dependencies
        let profileService = ServiceLocator.shared.resolveProfileService()
        presenter.profileService = profileService
        
        presenter.profileView = view
        presenter.router = router
        
        view.presenter = presenter
        
        router.viewController = view
        
        print("ProfileRouter: createModule called, router = \(router), viewController = \(router.viewController != nil ? "set" : "nil")")
        
        return view
    }
    
    func navigateToLogin() {
        print("ProfileRouter: navigateToLogin called, viewController = \(viewController != nil ? "set" : "nil")")
        // Try to pop to root first
        if let navController = viewController?.navigationController {
            print("ProfileRouter: navigationController found, popping to root")
            navController.popToRootViewController(animated: true)
        } else {
            // Fallback: dismiss if presented modally
            print("ProfileRouter: navigationController NOT found, trying dismiss")
            viewController?.dismiss(animated: true, completion: nil)
        }
    }
}
