# MVP Sample Project - iOS (UIKit)

A comprehensive **Model-View-Presenter (MVP)** architecture sample project for iOS learning purposes.

## 📋 Table of Contents

1. [What is MVP?](#what-is-mvp)
2. [Project Structure](#project-structure)
3. [MVP Components](#mvp-components)
4. [Data Flow](#data-flow)
5. [Key Features](#key-features)
6. [Getting Started](#getting-started)
7. [Testing](#testing)

---

## 🏗 What is MVP?

**MVP (Model-View-Presenter)** is a derivative of the MVC pattern that improves separation of concerns by introducing a **Presenter** as a middleman between View and Model.

### MVP vs MVC

| Aspect | MVC | MVP |
|--------|-----|-----|
| **Coupling** | View coupled with Model | View decoupled from Model |
| **Responsibility** | ViewController handles everything | Presenter handles logic |
| **Testability** | Hard to test UI logic | Easy to unit test Presenter |
| **Data Binding** | Direct binding | Through interfaces/protocols |

---

## 📁 Project Structure

```
MVP_Sample/
├── Base/                          # Base protocols & reusable components
│   └── BaseViewProtocol.swift
├── DI/                            # Dependency Injection
│   └── ServiceLocator.swift
├── Login/                         # Login Module
│   ├── Models/
│   │   └── UserModel.swift
│   ├── Views/
│   │   └── ViewController.swift
│   ├── Presenter/
│   │   └── LoginPresenter.swift
│   ├── Interactor/                # Business Logic Layer (Optional)
│   │   └── LoginInteractor.swift
│   ├── LoginContracts.swift       # Protocol definitions
│   └── LoginRouter.swift          # Navigation logic
├── Profile/                       # Profile Module
│   ├── Models/
│   │   └── ProfileModels.swift
│   ├── ProfileViewController.swift
│   ├── ProfilePresenter.swift
│   ├── ProfileRouter.swift
│   └── ProfileContracts.swift
├── NetworkService/                # Network Layer
│   └── NetworkService.swift
├── AuthService.swift              # Authentication Service
└── AppDelegate.swift
```

---

## 🔧 MVP Components

### 1. **Model**
- Represents data and business entities
- Example: `User`, `Profile`

### 2. **View (ViewController)**
- Displays data to user
- Forwards user actions to Presenter
- **Should NOT contain business logic**
- Implements View Protocol

### 3. **Presenter**
- Contains presentation logic
- Transforms Model data for View
- Handles user interactions
- **Easily testable**

### 4. **Router (Optional but Recommended)**
- Handles navigation between screens
- Keeps navigation logic out of Presenter

### 5. **Interactor (Clean Architecture variant)**
- Contains business logic
- Coordinates between services
- Optional layer for complex apps

---

## 🔄 Data Flow

```
┌─────────────┐      ┌─────────────┐      ┌─────────────┐
│    View     │ ───► │  Presenter  │ ───► │    Model    │
│ (VC/Proto)  │ ◄─── │  (Logic)    │ ◄─── │   (Data)    │
└─────────────┘      └─────────────┘      └─────────────┘
       │                    │
       ▼                    ▼
┌─────────────┐      ┌─────────────┐
│    User     │      │   Router    │
│  Actions    │      │ (Navigate)  │
└─────────────┘      └─────────────┘
```

### Flow Example: Login

1. **User** enters credentials → taps Login button
2. **View** calls `presenter.login(username, password)`
3. **Presenter** validates & calls `AuthService`
4. **AuthService** returns success/failure
5. **Presenter** tells View to `showWelcome()` or `showError()`
6. **Presenter** tells **Router** to navigate to Profile

---

## ✨ Key Features

### ✅ Implemented Patterns

- [x] **Protocol-Driven Design** - All communication through protocols
- [x] **Service Locator Pattern** - Centralized dependency management
- [x] **Dependency Injection** - Services injected via ServiceLocator
- [x] **Router Pattern** - Centralized navigation logic
- [x] **Interactor Layer** - Optional business logic layer
- [x] **Unit Testing** - Mock objects for testing
- [x] **Network Service** - Generic API layer with protocols

### 📦 Modules

| Module | Description |
|--------|-------------|
| **Login** | User authentication with validation |
| **Profile** | Display user profile data |

---

## 🔧 Service Locator (Dependency Injection)

The `ServiceLocator` is a centralized container that manages and provides dependencies throughout the app.

### How It Works

```
┌─────────────────────────────────────────┐
│          ServiceLocator                 │
│  ┌───────────────────────────────────┐  │
│  │  Services:                        │  │
│  │  • AuthService                    │  │
│  │  • NetworkService                 │  │
│  │  • ProfileService                 │  │
│  └───────────────────────────────────┘  │
│              ↓ resolve()                │
│         Return Service Instance         │
└─────────────────────────────────────────┘
```

### Usage Example

**1. Register Services (at app startup)**

```swift
// ServiceLocator.swift - Done automatically at init
private func registerServices() {
    authService = AuthService()
    networkService = NetworkService()
    profileService = ProfileService()
}
```

**2. Resolve Services (in Router/Presenter)**

```swift
// In LoginRouter.swift
static func createModule() -> UIViewController {
    let presenter = LoginPresenter()
    presenter.authService = ServiceLocator.shared.resolveAuthService()
    // ...
}

// In ProfileRouter.swift
static func createModule() -> UIViewController {
    let presenter = ProfilePresenter()
    presenter.profileService = ServiceLocator.shared.resolveProfileService()
    // ...
}
```

**3. Mock Services for Testing**

```swift
// In Unit Tests
func testLoginWithMockService() {
    let mockNetworkService = MockNetworkService()
    mockNetworkService.shouldSucceed = true
    
    ServiceLocator.shared.registerMockNetworkService(mockNetworkService)
    
    // Now test uses the mock service
}
```

### Benefits

| Benefit | Description |
|---------|-------------|
| **Single Source of Truth** | All dependencies registered in one place |
| **Easy Testing** | Swap real services with mocks |
| **Loose Coupling** | Components don't create their own dependencies |
| **Lifecycle Management** | Control when services are created/destroyed |

---

## 🚀 Getting Started

### Prerequisites

- Xcode 14+
- iOS 15+
- Swift 5.7+

### Installation

1. Clone the repository
2. Open `MVP_Sample.xcodeproj`
3. Build and run (⌘R)

### Usage

**Login Credentials:**
- Username: `admin`
- Password: `1234`

---

## 🧪 Testing

### Run Tests

```bash
# In Xcode
⌘U (Run tests)

# Or via command line
xcodebuild test -scheme MVP_Sample -destination 'platform=iOS Simulator,name=iPhone 14'
```

### Test Coverage

- `LoginPresenterTests.swift` - Tests for login business logic
- Mock objects for View, Router, and AuthService

### Writing Tests

```swift
// Example: Test successful login
func testLogin_WithValidCredentials_NavigatesToProfile() {
    // Given
    mockAuthService.shouldReturnSuccess = true
    
    // When
    presenter.login(username: "admin", password: "1234")
    
    // Then
    XCTAssertTrue(mockRouter.navigateToProfileCalled)
}
```

---

## 📚 Best Practices

### ✅ DO

- Keep View "dumb" - only display data & forward actions
- Use protocols for all Presenter-View communication
- Put business logic in Presenter or Interactor
- Write unit tests for Presenters
- Use Router for navigation logic

### ❌ DON'T

- Put business logic in ViewController
- Directly access Model from View
- Create tight coupling between components
- Skip protocol definitions

---

## 🔍 Code Examples

### View Protocol (Contract)

```swift
protocol LoginViewProtocol: AnyObject {
    func showWelcome(message: String)
    func showError(message: String)
}
```

### Presenter Protocol (Contract)

```swift
protocol LoginPresenterProtocol: AnyObject {
    func login(username: String, password: String)
    func viewDidLoad()
}
```

### View Implementation

```swift
class ViewController: UIViewController {
    var presenter: LoginPresenterProtocol!
    
    @IBAction func loginBtnTapped(_ sender: Any) {
        presenter.login(username: userTF.text!, password: passwordTF.text!)
    }
}

extension ViewController: LoginViewProtocol {
    func showWelcome(message: String) {
        errorLabel.text = message
    }
    
    func showError(message: String) {
        errorLabel.text = message
    }
}
```

### Presenter Implementation

```swift
class LoginPresenter: LoginPresenterProtocol {
    weak var view: LoginViewProtocol?
    var router: LoginRouter?
    var authService: AuthService?
    
    func login(username: String, password: String) {
        authService?.login(username: username, password: password) { [weak self] success in
            if success {
                self?.router?.navigateToProfile()
            } else {
                self?.view?.showError(message: "Invalid credentials")
            }
        }
    }
}
```

---

## 📖 Additional Resources

- [MVP Pattern on Wikipedia](https://en.wikipedia.org/wiki/Model%E2%80%93view%E2%80%93presenter)
- [Apple's MVC Documentation](https://developer.apple.com/library/archive/documentation/General/Conceptual/DevPedia-CocoaCore/MVC.html)
- [Clean Architecture by Uncle Bob](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

---

## 👨‍💻 Author

Created for MVP learning purposes.

## 📄 License

Free to use for learning purposes.
