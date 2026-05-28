import Combine
import Foundation

protocol APIClientProtocol {
    func login(request: LoginRequest) -> AnyPublisher<(AuthToken, UserProfile), APIError>
    func fetchDashboard(accessToken: String) -> AnyPublisher<DashboardPayload, APIError>
    func refresh(refreshToken: String) -> AnyPublisher<AuthToken, APIError>
}

enum APIError: LocalizedError, Equatable {
    case invalidCredentials
    case invalidResponse
    case unauthorized
    case transport(String)

    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "The username or password is incorrect."
        case .invalidResponse:
            return "The server returned data the app could not read."
        case .unauthorized:
            return "Your session expired. Please sign in again."
        case .transport(let message):
            return message
        }
    }
}

final class APIClient: APIClientProtocol {
    private let baseURL: URL
    private let session: URLSession
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder

    init(baseURL: URL = URL(string: "https://example-bank-api.local")!, session: URLSession = .shared) {
        self.baseURL = baseURL
        self.session = session
        self.decoder = JSONDecoder()
        self.decoder.dateDecodingStrategy = .iso8601
        self.encoder = JSONEncoder()
        self.encoder.dateEncodingStrategy = .iso8601
    }

    func login(request: LoginRequest) -> AnyPublisher<(AuthToken, UserProfile), APIError> {
        // Demo fallback keeps the sample runnable without a backend.
        guard request.username.lowercased() == "demo", request.password == "Password123" else {
            return Fail(error: APIError.invalidCredentials).eraseToAnyPublisher()
        }

        let token = AuthToken(
            accessToken: "demo-access-token",
            refreshToken: "demo-refresh-token",
            expiresAt: Date().addingTimeInterval(60 * 15)
        )
        let profile = UserProfile(id: "u-1001", displayName: "Prudhvi", email: "prudhvi@example.com")

        return Just((token, profile))
            .delay(for: .milliseconds(450), scheduler: DispatchQueue.global(qos: .userInitiated))
            .setFailureType(to: APIError.self)
            .eraseToAnyPublisher()
    }

    func fetchDashboard(accessToken: String) -> AnyPublisher<DashboardPayload, APIError> {
        guard !accessToken.isEmpty else {
            return Fail(error: APIError.unauthorized).eraseToAnyPublisher()
        }

        let payload = DashboardPayload(
            accounts: [
                Account(id: "checking", name: "Secure Checking", maskedNumber: "•••• 0842", balance: 4287.26, currencyCode: "USD"),
                Account(id: "savings", name: "Emergency Savings", maskedNumber: "•••• 5110", balance: 18540.90, currencyCode: "USD")
            ],
            walletCards: [
                WalletCard(id: "card-1", network: "Visa", nickname: "Everyday Debit", lastFour: "0842", isDefault: true),
                WalletCard(id: "card-2", network: "Mastercard", nickname: "Travel Credit", lastFour: "7719", isDefault: false)
            ],
            transactions: [
                Transaction(id: "tx-1", merchant: "Direct Deposit", amount: 2450.00, postedAt: Date().addingTimeInterval(-86400), status: .posted),
                Transaction(id: "tx-2", merchant: "Mobile Wallet Tap", amount: -18.72, postedAt: Date().addingTimeInterval(-3200), status: .pending),
                Transaction(id: "tx-3", merchant: "Utility Payment", amount: -96.18, postedAt: Date().addingTimeInterval(-172800), status: .posted)
            ]
        )

        return Just(payload)
            .delay(for: .milliseconds(350), scheduler: DispatchQueue.global(qos: .userInitiated))
            .setFailureType(to: APIError.self)
            .eraseToAnyPublisher()
    }

    func refresh(refreshToken: String) -> AnyPublisher<AuthToken, APIError> {
        guard !refreshToken.isEmpty else {
            return Fail(error: APIError.unauthorized).eraseToAnyPublisher()
        }

        let token = AuthToken(
            accessToken: "demo-access-token-refreshed",
            refreshToken: refreshToken,
            expiresAt: Date().addingTimeInterval(60 * 15)
        )

        return Just(token)
            .setFailureType(to: APIError.self)
            .eraseToAnyPublisher()
    }

    private func request<T: Decodable>(
        path: String,
        method: String = "GET",
        accessToken: String? = nil,
        body: Encodable? = nil
    ) -> AnyPublisher<T, APIError> {
        var request = URLRequest(url: baseURL.appendingPathComponent(path))
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        if let accessToken {
            request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        }

        if let body {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            do {
                request.httpBody = try encoder.encode(AnyEncodable(body))
            } catch {
                return Fail(error: APIError.transport(error.localizedDescription)).eraseToAnyPublisher()
            }
        }

        return session.dataTaskPublisher(for: request)
            .mapError { APIError.transport($0.localizedDescription) }
            .tryMap { data, response in
                guard let httpResponse = response as? HTTPURLResponse else {
                    throw APIError.invalidResponse
                }
                guard httpResponse.statusCode != 401 else {
                    throw APIError.unauthorized
                }
                guard (200..<300).contains(httpResponse.statusCode) else {
                    throw APIError.invalidResponse
                }
                return data
            }
            .decode(type: T.self, decoder: decoder)
            .mapError { error in
                if let apiError = error as? APIError {
                    return apiError
                }
                return APIError.transport(error.localizedDescription)
            }
            .eraseToAnyPublisher()
    }
}

private struct AnyEncodable: Encodable {
    private let encodeValue: (Encoder) throws -> Void

    init(_ wrapped: Encodable) {
        self.encodeValue = wrapped.encode
    }

    func encode(to encoder: Encoder) throws {
        try encodeValue(encoder)
    }
}
