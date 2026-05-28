import Foundation

struct LoginRequest: Codable, Equatable {
    let username: String
    let password: String
}

struct AuthToken: Codable, Equatable {
    let accessToken: String
    let refreshToken: String
    let expiresAt: Date
}

struct UserProfile: Codable, Equatable {
    let id: String
    let displayName: String
    let email: String
}

struct SessionState: Equatable {
    var profile: UserProfile?
    var token: AuthToken?
    var isAuthenticated: Bool {
        token != nil && profile != nil
    }
}
