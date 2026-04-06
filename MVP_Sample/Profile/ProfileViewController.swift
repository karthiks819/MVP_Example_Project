//
//  ProfileViewController.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import UIKit

class ProfileViewController: UIViewController {

    var presenter: ProfilePresenterProtocol?

    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var emailLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Presenter should be set by ProfileRouter.createModule()
        // Only create if not already set (for storyboard direct instantiation)
        if presenter == nil {
            let router = ProfileRouter()
            router.viewController = self
            
            let presenter = ProfilePresenter()
            presenter.profileView = self
            presenter.router = router
            presenter.profileService = ServiceLocator.shared.resolveProfileService()
            
            self.presenter = presenter
        }
        presenter?.viewDidLoad()
    }


    @IBAction func logoutButtonAction(_ sender: UIButton) {
        print("ProfileViewController: logoutButtonAction tapped")
        print("ProfileViewController: presenter = \(presenter != nil ? "set" : "nil")")
        presenter?.dismissToLogin()
    }


}

extension ProfileViewController: ProfileViewProtocol {
    func popToLoginVC() {
        self.navigationController?.popToRootViewController(animated: true)
    }

    func display(profile: ProfileDisplayModel) {
        userNameLabel.text = profile.displayName
        emailLabel.text = profile.displayEmail
    }

}
