//
//  LoginRouter.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import UIKit

class LoginRouter {

    weak var viewController: UIViewController?

    static func createModule() -> UIViewController {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let view = storyboard.instantiateViewController(withIdentifier: "ViewController") as! ViewController

        let presenter = LoginPresenter()
        let router = LoginRouter()
        
        // Using ServiceLocator to resolve dependencies
        let authService = ServiceLocator.shared.resolveAuthService()
        presenter.authService = authService

        view.presenter = presenter

        presenter.view = view
        presenter.router = router

        router.viewController = view

        return view
    }


    func navigateToProfile() {
        let profileVC = ProfileRouter.createModule()
        viewController?.navigationController?.pushViewController(profileVC, animated: true)
    }
}
