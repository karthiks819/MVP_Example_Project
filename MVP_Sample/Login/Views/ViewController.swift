//
//  ViewController.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var userTF: UITextField!
    @IBOutlet weak var passwordTF: UITextField!
    @IBOutlet weak var errorLabel: UILabel!


    var presenter: LoginPresenterProtocol!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Presenter should be set by LoginRouter.createModule()
        // Only create if not already set (fallback for storyboard direct instantiation)
        if presenter == nil {
            let presenter = LoginPresenter()
            let router = LoginRouter()
            router.viewController = self
            
            presenter.view = self
            presenter.router = router
            presenter.authService = ServiceLocator.shared.resolveAuthService()
            
            self.presenter = presenter
        }

        presenter.viewDidLoad()
    }

    @IBAction func loginBtnTapped(_ sender: Any) {
        if let user = userTF.text, let password = passwordTF.text {
            presenter.login(username: user, password: password)
        }
    }
}

extension ViewController: LoginViewProtocol {
    func showWelcome(message: String) {
        self.errorLabel.text = message
    }

    func showError(message: String) {
        self.errorLabel.text = message
    }



}
