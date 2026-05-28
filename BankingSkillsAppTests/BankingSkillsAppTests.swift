import Combine
import XCTest
@testable import BankingSkillsApp

final class BankingSkillsAppTests: XCTestCase {
    private var cancellables = Set<AnyCancellable>()

    func testDemoLoginStoresSession() {
        let store = InMemorySecureStore()
        let service = AuthService(apiClient: MockAPIClient(), secureStore: store)
        let expectation = expectation(description: "login")

        service.signIn(username: "demo", password: "Password123")
            .sink { completion in
                if case .failure(let error) = completion {
                    XCTFail("Unexpected login failure: \(error)")
                }
                expectation.fulfill()
            } receiveValue: { state in
                XCTAssertTrue(state.isAuthenticated)
                XCTAssertEqual(state.profile?.displayName, "Test User")
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
        XCTAssertNoThrow(try store.read(account: SecureStoreKey.authToken.rawValue))
    }

    func testDashboardClientReturnsWalletData() {
        let client = MockAPIClient()
        let expectation = expectation(description: "dashboard")

        client.fetchDashboard(accessToken: "token")
            .sink { completion in
                if case .failure(let error) = completion {
                    XCTFail("Unexpected dashboard failure: \(error)")
                }
                expectation.fulfill()
            } receiveValue: { payload in
                XCTAssertEqual(payload.accounts.count, 1)
                XCTAssertEqual(payload.walletCards.first?.lastFour, "1234")
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }
}

private final class MockAPIClient: APIClientProtocol {
    func login(request: LoginRequest) -> AnyPublisher<(AuthToken, UserProfile), APIError> {
        let token = AuthToken(accessToken: "token", refreshToken: "refresh", expiresAt: Date().addingTimeInterval(300))
        let profile = UserProfile(id: "1", displayName: "Test User", email: "test@example.com")
        return Just((token, profile)).setFailureType(to: APIError.self).eraseToAnyPublisher()
    }

    func fetchDashboard(accessToken: String) -> AnyPublisher<DashboardPayload, APIError> {
        let payload = DashboardPayload(
            accounts: [Account(id: "1", name: "Checking", maskedNumber: "•••• 1234", balance: 10, currencyCode: "USD")],
            walletCards: [WalletCard(id: "1", network: "Visa", nickname: "Debit", lastFour: "1234", isDefault: true)],
            transactions: []
        )
        return Just(payload).setFailureType(to: APIError.self).eraseToAnyPublisher()
    }

    func refresh(refreshToken: String) -> AnyPublisher<AuthToken, APIError> {
        Just(AuthToken(accessToken: "new", refreshToken: refreshToken, expiresAt: Date().addingTimeInterval(300)))
            .setFailureType(to: APIError.self)
            .eraseToAnyPublisher()
    }
}

private final class InMemorySecureStore: SecureStoring {
    private var values: [String: Data] = [:]

    func save(_ data: Data, account: String) throws {
        values[account] = data
    }

    func read(account: String) throws -> Data {
        guard let value = values[account] else {
            throw SecureStoreError.notFound
        }
        return value
    }

    func delete(account: String) throws {
        values.removeValue(forKey: account)
    }
}
