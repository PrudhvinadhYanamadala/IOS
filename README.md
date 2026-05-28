# BankingSkillsApp

BankingSkillsApp is a native iOS demo project created to show the iOS, mobile app, backend integration, security, testing, and CI/CD skills commonly requested for enterprise banking roles.

The app is intentionally small, but it includes the same building blocks used in real production iPhone apps: onboarding, authentication, secure token storage, REST/JSON networking, session handling, a banking dashboard, mobile wallet cards, app lifecycle handling, push notification setup, UIKit interoperability, Objective-C interoperability, and unit tests.

## What The App Does

The app has three main user flows:

1. Onboarding
   - Introduces secure mobile banking features.
   - Shows token-based sign-in, wallet controls, and push notification opt-in.
   - Requests push notification permission when onboarding is completed.

2. Login
   - Uses demo credentials to simulate authentication.
   - Stores the authenticated session securely.
   - Shows a UIKit-based security badge inside a SwiftUI screen.

3. Dashboard
   - Displays the signed-in user profile.
   - Shows checking and savings accounts.
   - Shows mobile wallet cards.
   - Shows recent banking transactions.
   - Provides sign-out behavior.

Demo credentials:

- Username: `demo`
- Password: `Password123`

## Project Structure

```text
BankingSkillsApp.xcodeproj
BankingSkillsApp/
  Sources/
    App/
      BankingSkillsApp.swift
      AppDelegate.swift
      Info.plist
    Models/
      Account.swift
      AuthModels.swift
    Services/
      APIClient.swift
      AuthService.swift
      KeychainStore.swift
      PushNotificationService.swift
    ViewModels/
      SessionViewModel.swift
      DashboardViewModel.swift
    Views/
      RootView.swift
      OnboardingView.swift
      LoginView.swift
      DashboardView.swift
    UIKit/
      UIKitSecurityBadge.swift
    ObjC/
      LegacyAuditFormatter.h
      LegacyAuditFormatter.m
      BankingSkillsApp-Bridging-Header.h
BankingSkillsAppTests/
  BankingSkillsAppTests.swift
preview/
  index.html
  app-preview.png
  dashboard-preview.png
.github/workflows/
  ios-ci.yml
```

## Important Files

### `BankingSkillsApp.swift`

This is the SwiftUI app entry point. It creates the app window, installs the root view, and connects the app delegate with the SwiftUI app using `@UIApplicationDelegateAdaptor`.

Skills shown:

- Swift
- SwiftUI
- Xcode app target setup
- iOS app lifecycle integration

### `AppDelegate.swift`

This file handles classic iOS lifecycle callbacks and push notification registration callbacks.

It includes:

- `didFinishLaunchingWithOptions`
- `applicationDidEnterBackground`
- `applicationWillEnterForeground`
- `didRegisterForRemoteNotificationsWithDeviceToken`

Skills shown:

- UIKit lifecycle
- iOS app lifecycle
- Push notification setup
- Session refresh and background behavior

### `RootView.swift`

This view decides which screen to show:

- Onboarding if onboarding is not complete.
- Dashboard if the user is authenticated.
- Login if the user is not authenticated.

Skills shown:

- SwiftUI conditional navigation
- App state management
- User flow control

### `OnboardingView.swift`

This is the first-time user experience. It explains the secure banking features and calls `completeOnboarding()` when the user continues.

Skills shown:

- Mobile onboarding flows
- SwiftUI UI development
- Push notification opt-in trigger

### `LoginView.swift`

This screen accepts username and password input and calls the authentication flow.

It also embeds a UIKit view using `UIKitSecurityBadge`.

Skills shown:

- Authentication UI
- Secure login flow
- SwiftUI forms
- UIKit and SwiftUI interoperability
- Error display
- Loading state handling

### `DashboardView.swift`

This is the main banking screen after login. It displays profile, accounts, mobile wallet cards, and recent transactions.

Skills shown:

- Mobile UI development
- Banking dashboard layout
- Mobile wallet features
- List-based iOS UI
- Currency formatting
- Sign-out flow
- Error handling

### `SessionViewModel.swift`

This view model owns authentication state for the app.

It handles:

- Restoring a saved session.
- Signing in.
- Signing out.
- Completing onboarding.
- Refreshing a session when needed.
- Lock/background lifecycle behavior.

Skills shown:

- Combine
- MVVM architecture
- Session management
- Authentication state
- Error handling
- Production-style app state ownership

### `DashboardViewModel.swift`

This view model loads dashboard data from the API client and exposes data to the SwiftUI dashboard.

Skills shown:

- Combine
- API integration
- Async loading state
- Error handling
- Separation of UI and data logic

### `APIClient.swift`

This file represents backend communication.

The app currently uses demo data so it runs without a backend, but the file also includes a REST-ready request helper that supports:

- URL requests
- HTTP methods
- JSON encoding
- JSON decoding
- Bearer token authentication
- HTTP status validation
- Unauthorized handling
- Transport error mapping
- Combine publishers

Skills shown:

- REST APIs
- JSON handling
- Network requests
- API authentication
- Backend communication
- Typed error handling
- Combine

### `AuthService.swift`

This service coordinates authentication between the API client and secure storage.

It handles:

- Login request.
- Saving auth token and user profile.
- Restoring a session.
- Refreshing a token.
- Signing out and clearing secure storage.

Skills shown:

- Authentication systems
- Token/session management
- Secure credential workflow
- Service-oriented architecture

### `KeychainStore.swift`

This is the secure storage layer. It stores sensitive auth data using the iOS Keychain.

It uses:

- `SecItemAdd`
- `SecItemCopyMatching`
- `SecItemDelete`
- `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`

Skills shown:

- Secure credential storage
- Secure coding
- Keychain usage
- Banking security mindset

### `PushNotificationService.swift`

This file requests notification permission and stores the remote notification device token after registration.

Skills shown:

- Push notifications
- Device token handling
- iOS permissions

### `UIKitSecurityBadge.swift`

This file creates a UIKit `UIView` and embeds it into SwiftUI using `UIViewRepresentable`.

Skills shown:

- UIKit
- SwiftUI and UIKit interoperability
- Auto Layout
- Mobile UI development

### `LegacyAuditFormatter.m`

This is a small Objective-C class used from Swift through a bridging header.

It simulates a legacy banking/audit utility that a modern Swift app might still need to call.

Skills shown:

- Objective-C
- Swift and Objective-C interoperability
- Bridging headers
- Working with legacy code

### `BankingSkillsAppTests.swift`

The unit tests cover:

- Demo login.
- Session storage.
- Dashboard payload loading.
- Wallet data availability.

Skills shown:

- Testing
- XCTest
- Mock API client
- Mock secure store
- Dependency injection

### `.github/workflows/ios-ci.yml`

This GitHub Actions workflow runs iOS tests on a macOS runner with Xcode.

Skills shown:

- CI/CD pipelines
- GitHub Actions
- Automated testing
- SDLC practices

### `preview/index.html`

This is a browser-only visual preview of the native iOS app. It is not the real iOS app, but it helps you quickly show what the app looks like without opening Xcode.

The browser preview includes:

- Onboarding screen
- Login screen
- Dashboard screen
- Account cards
- Mobile wallet cards
- Recent transactions

## How To Run The Native iOS App

1. Open `BankingSkillsApp.xcodeproj` in Xcode.
2. Select the `BankingSkillsApp` scheme.
3. Choose an iPhone simulator.
4. Press Run.
5. Use the demo credentials:
   - Username: `demo`
   - Password: `Password123`

Important: this environment currently points `xcodebuild` to Command Line Tools instead of full Xcode. If command-line builds fail, select full Xcode:

```bash
sudo xcode-select -s /Applications/Xcode.app
```

Then run tests:

```bash
xcodebuild test \
  -project BankingSkillsApp.xcodeproj \
  -scheme BankingSkillsApp \
  -destination 'platform=iOS Simulator,name=iPhone 16'
```

## How To Preview In The Browser

The browser preview is served from the `preview` folder.

Start the local server:

```bash
cd preview
python3 -m http.server 4173
```

Open:

```text
http://localhost:4173
```

Jump directly to the dashboard preview:

```text
http://localhost:4173?screen=dashboard
```

Preview screenshots are saved here:

- `preview/app-preview.png`
- `preview/dashboard-preview.png`

## Skill Mapping

### Core iOS Skills

- Swift: used across models, services, view models, and views.
- Objective-C: used in `LegacyAuditFormatter.m`.
- Xcode: project and scheme are included in `BankingSkillsApp.xcodeproj`.
- UIKit: used in `AppDelegate.swift` and `UIKitSecurityBadge.swift`.
- SwiftUI: used for onboarding, login, dashboard, and app routing.
- Combine: used for authentication and dashboard data publishers.
- iOS app lifecycle: handled through `AppDelegate.swift`.
- Mobile UI development: shown in SwiftUI screens and UIKit badge.
- Debugging mobile apps: project has typed errors, loading states, and testable services.

### Mobile App Development Skills

- API integration: `APIClient.swift`.
- Authentication systems: `AuthService.swift` and `SessionViewModel.swift`.
- Secure credential storage: `KeychainStore.swift`.
- Mobile wallet features: wallet cards in `DashboardView.swift`.
- User onboarding flows: `OnboardingView.swift`.
- Push notifications: `PushNotificationService.swift`.
- App performance optimization: state is split into services and view models, and UI updates happen through published state.
- Error handling: `APIError`, login errors, dashboard errors, and unauthorized session handling.

### Backend And Integration Skills

- REST APIs: request helper in `APIClient.swift`.
- JSON handling: Codable models and JSON encoders/decoders.
- Network requests: URLSession-based request helper.
- API authentication: bearer-token header support.
- Backend communication: service layer communicates through `APIClientProtocol`.
- Session management: session restore, refresh, and sign-out flows.

### Software Engineering Skills

- SDLC understanding: organized project structure, tests, and CI workflow.
- Agile/Scrum readiness: feature areas are separated clearly for team work.
- Git/version control: project files are ready to commit.
- CI/CD pipelines: GitHub Actions workflow included.
- Testing: XCTest unit tests included.
- Debugging: typed errors and isolated services make problems easier to trace.
- Production support: session handling, secure storage, and error states reflect production concerns.
- System design: MVVM plus service layer separates UI, state, networking, and storage.
- Cross-team collaboration: API protocols and typed models create clear contracts between app and backend.

### Security Skills

- Secure coding: avoids storing credentials in plain app state after sign-in.
- Authentication flows: login and token refresh are modeled.
- Token/session management: `AuthToken`, `SessionState`, and refresh flow.
- Data encryption awareness: uses iOS Keychain, which is the correct platform storage for sensitive auth data.
- Secure storage: `KeychainStore.swift`.
- Compliance mindset: audit-style Objective-C utility and structured session behavior.

### Cloud And DevOps

- AWS basics: not directly implemented because this is an iOS client app, but the API layer is ready to talk to any backend hosted on AWS or another cloud.
- Deployment pipelines: GitHub Actions workflow included.
- DevOps collaboration: the CI file gives mobile and DevOps teams a common automation entry point.

### Soft Skills Represented

- Communication: README explains the architecture and intent clearly.
- Team collaboration: protocols and separated layers make ownership boundaries clear.
- Problem solving: app demonstrates secure auth, session restore, lifecycle, and UI flow decisions.
- Independent work: project is runnable as a standalone demo.
- Learning ability: includes SwiftUI, UIKit, Combine, Objective-C, and Keychain together.
- Agile participation: project is split into feature-sized files that can map to stories or tickets.
- Ownership mindset: includes tests, CI, documentation, and a preview.

## What You Already Match Well

Your current strengths map naturally into this project:

- React/frontend development maps to SwiftUI screen development.
- REST APIs map to `APIClient.swift`.
- Authentication systems map to `AuthService.swift`.
- CI/CD maps to `.github/workflows/ios-ci.yml`.
- Agile maps to the feature-based structure.
- Full-stack development maps to understanding app/backend contracts.
- Secure backend workflows map to token handling and Keychain storage.
- Cloud exposure maps to API integration and CI/CD.
- Production debugging maps to typed errors, isolated services, and testable boundaries.

## Weak Areas This Project Helps You Practice

This project gives you hands-on examples for the areas you listed as weaker:

- Swift
- Objective-C
- UIKit
- SwiftUI
- Combine
- Native iOS architecture
- Real iOS app flow
- App lifecycle
- App Store-style project structure

## Native App Versus Browser Preview

The native app is the real iOS implementation.

The browser preview is only a visual helper. It lets you quickly see the screens without opening Xcode, but it does not replace Swift, SwiftUI, UIKit, Keychain, Combine, or the iOS lifecycle code.

Use the browser preview for quick presentation. Use Xcode for real iOS development and testing.

## Next Improvements

Good follow-up features would be:

- Connect `APIClient` to a real backend.
- Add biometric login with Face ID using LocalAuthentication.
- Add App Store signing settings.
- Add UI tests with XCUITest.
- Add SwiftLint or SwiftFormat.
- Add real push notification backend registration.
- Add accessibility labels for all controls.
- Add environment-specific API configuration.
