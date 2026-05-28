import Combine
import Foundation

@MainActor
final class SessionViewModel: ObservableObject {
    @Published private(set) var state = SessionState()
    @Published var username = "demo"
    @Published var password = "Password123"
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    @Published var hasCompletedOnboarding: Bool

    private let authService: AuthServiceProtocol
    private var cancellables = Set<AnyCancellable>()

    init(authService: AuthServiceProtocol = AuthService()) {
        self.authService = authService
        self.hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")
        self.state = authService.restoreSession()
    }

    func completeOnboarding() {
        hasCompletedOnboarding = true
        UserDefaults.standard.set(true, forKey: "hasCompletedOnboarding")
        PushNotificationService.shared.requestAuthorization()
    }

    func signIn() {
        isLoading = true
        errorMessage = nil

        authService.signIn(username: username, password: password)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] state in
                self?.state = state
            }
            .store(in: &cancellables)
    }

    func signOut() {
        authService.signOut()
        state = SessionState()
    }

    func lockForBackgrounding() {
        guard state.isAuthenticated else { return }
        errorMessage = nil
    }

    func refreshSessionIfNeeded() {
        guard let token = state.token, token.expiresAt.timeIntervalSinceNow < 60 else {
            return
        }

        authService.refreshSession(state)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                    self?.signOut()
                }
            } receiveValue: { [weak self] state in
                self?.state = state
            }
            .store(in: &cancellables)
    }
}
