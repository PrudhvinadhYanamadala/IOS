import Combine
import Foundation

protocol AuthServiceProtocol {
    func restoreSession() -> SessionState
    func signIn(username: String, password: String) -> AnyPublisher<SessionState, APIError>
    func refreshSession(_ state: SessionState) -> AnyPublisher<SessionState, APIError>
    func signOut()
}

final class AuthService: AuthServiceProtocol {
    private let apiClient: APIClientProtocol
    private let secureStore: SecureStoring

    init(apiClient: APIClientProtocol = APIClient(), secureStore: SecureStoring = KeychainStore()) {
        self.apiClient = apiClient
        self.secureStore = secureStore
    }

    func restoreSession() -> SessionState {
        guard
            let tokenData = try? secureStore.read(account: SecureStoreKey.authToken.rawValue),
            let profileData = try? secureStore.read(account: SecureStoreKey.userProfile.rawValue),
            let token = try? JSONDecoder.iso8601.decode(AuthToken.self, from: tokenData),
            let profile = try? JSONDecoder.iso8601.decode(UserProfile.self, from: profileData),
            token.expiresAt > Date()
        else {
            return SessionState()
        }

        return SessionState(profile: profile, token: token)
    }

    func signIn(username: String, password: String) -> AnyPublisher<SessionState, APIError> {
        apiClient.login(request: LoginRequest(username: username, password: password))
            .tryMap { [secureStore] token, profile in
                try secureStore.save(JSONEncoder.iso8601.encode(token), account: SecureStoreKey.authToken.rawValue)
                try secureStore.save(JSONEncoder.iso8601.encode(profile), account: SecureStoreKey.userProfile.rawValue)
                return SessionState(profile: profile, token: token)
            }
            .mapError { ($0 as? APIError) ?? .transport($0.localizedDescription) }
            .eraseToAnyPublisher()
    }

    func refreshSession(_ state: SessionState) -> AnyPublisher<SessionState, APIError> {
        guard let profile = state.profile, let refreshToken = state.token?.refreshToken else {
            return Fail(error: APIError.unauthorized).eraseToAnyPublisher()
        }

        return apiClient.refresh(refreshToken: refreshToken)
            .tryMap { [secureStore] token in
                try secureStore.save(JSONEncoder.iso8601.encode(token), account: SecureStoreKey.authToken.rawValue)
                return SessionState(profile: profile, token: token)
            }
            .mapError { ($0 as? APIError) ?? .transport($0.localizedDescription) }
            .eraseToAnyPublisher()
    }

    func signOut() {
        try? secureStore.delete(account: SecureStoreKey.authToken.rawValue)
        try? secureStore.delete(account: SecureStoreKey.userProfile.rawValue)
    }
}

enum SecureStoreKey: String {
    case authToken
    case userProfile
}

extension JSONDecoder {
    static var iso8601: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }
}

extension JSONEncoder {
    static var iso8601: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        return encoder
    }
}
