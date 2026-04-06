//
//  BaseViewProtocol.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

// MARK: - Base View Protocol
protocol BaseViewProtocol: AnyObject {
    func showLoading()
    func hideLoading()
    func showError(message: String)
}

// MARK: - Base Presenter Protocol
protocol BasePresenterProtocol: AnyObject {
    func viewDidLoad()
    func viewWillAppear()
    func viewWillDisappear()
}

// MARK: - Base Router Protocol
protocol BaseRouterProtocol: AnyObject {
    func navigateBack()
}
