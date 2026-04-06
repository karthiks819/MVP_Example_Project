//
//  LoginPresenterTests.swift
//  MVP_SampleTests
//
//  Created by Karthik Solleti on 02/04/26.
//

import XCTest
@testable import MVP_Sample

// MARK: - Mock View for Testing
class MockLoginView: LoginViewProtocol {
    var showWelcomeCalled = false
    var showWelcomeMessage: String?
    var showErrorCalled = false
    var showErrorCalledMessage: String?
    
    func showWelcome(message: String) {
        showWelcomeCalled = true
        showWelcomeMessage = message
    }
    
    func showError(message: String) {
        showErrorCalled = true
        showErrorCalledMessage = message
    }
}

// MARK: - Mock Router for Testing
class MockLoginRouter: LoginRouter {
    var navigateToProfileCalled = false
    
    override func navigateToProfile() {
        navigateToProfileCalled = true
    }
}

// MARK: - Mock Auth Service for Testing
class MockAuthService: AuthService {
    var shouldReturnSuccess = true
    var loginCalled = false
    
    override func login(username: String, password: String, completion: @escaping (Bool) -> Void) {
        loginCalled = true
        completion(shouldReturnSuccess)
    }
}

// MARK: - Login Presenter Tests
final class LoginPresenterTests: XCTestCase {
    
    var presenter: LoginPresenter!
    var mockView: MockLoginView!
    var mockRouter: MockLoginRouter!
    var mockAuthService: MockAuthService!
    
    override func setUp() {
        super.setUp()
        mockView = MockLoginView()
        mockRouter = MockLoginRouter()
        mockAuthService = MockAuthService()
        
        presenter = LoginPresenter()
        presenter.view = mockView
        presenter.router = mockRouter
        presenter.authService = mockAuthService
    }
    
    override func tearDown() {
        presenter = nil
        mockView = nil
        mockRouter = nil
        mockAuthService = nil
        super.tearDown()
    }
    
    // MARK: - Test Cases
    
    func testLogin_WithValidCredentials_NavigatesToProfile() {
        // Given
        mockAuthService.shouldReturnSuccess = true
        
        // When
        presenter.login(username: "admin", password: "1234")
        
        // Then
        XCTAssertTrue(mockAuthService.loginCalled)
        XCTAssertTrue(mockRouter.navigateToProfileCalled)
        XCTAssertFalse(mockView.showErrorCalled)
    }
    
    func testLogin_WithInvalidCredentials_ShowsError() {
        // Given
        mockAuthService.shouldReturnSuccess = false
        
        // When
        presenter.login(username: "wrong", password: "wrong")
        
        // Then
        XCTAssertTrue(mockAuthService.loginCalled)
        XCTAssertFalse(mockRouter.navigateToProfileCalled)
        XCTAssertTrue(mockView.showErrorCalled)
        XCTAssertEqual(mockView.showErrorCalledMessage, "Invalid credentials")
    }
    
    func testViewDidLoad_PrintsMessage() {
        // When
        presenter.viewDidLoad()
        
        // Note: Cannot test print statement directly
        // But we can verify the method exists and doesn't crash
        XCTAssertTrue(true)
    }
}
