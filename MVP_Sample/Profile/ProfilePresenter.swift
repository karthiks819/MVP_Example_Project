//
//  ProfilePresenter.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

class ProfilePresenter: ProfilePresenterProtocol {
    weak var profileView: ProfileViewProtocol?
    var router: ProfileRouterProtocol?  // Strong reference to keep router alive
    var profileService: ProfileServiceProtocol?

    func viewDidLoad() {
        // Load profile data from service via ServiceLocator
        profileService?.getProfile { [weak self] profile in
            guard let self = self else { return }
            let displayModel = ProfileDisplayModel(from: profile)
            DispatchQueue.main.async {
                self.profileView?.display(profile: displayModel)
            }
        }
    }

    func dismissToLogin() {
        print("ProfilePresenter: dismissToLogin called")
        // Call logout service if needed
        profileService?.logout()
        router?.navigateToLogin()
    }

}
