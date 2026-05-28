import Foundation
import Security

protocol SecureStoring {
    func save(_ data: Data, account: String) throws
    func read(account: String) throws -> Data
    func delete(account: String) throws
}

enum SecureStoreError: Error, Equatable {
    case notFound
    case unexpectedStatus(OSStatus)
}

final class KeychainStore: SecureStoring {
    private let service: String

    init(service: String = "com.example.BankingSkillsApp") {
        self.service = service
    }

    func save(_ data: Data, account: String) throws {
        try? delete(account: account)

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly,
            kSecValueData as String: data
        ]

        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else {
            throw SecureStoreError.unexpectedStatus(status)
        }
    }

    func read(account: String) throws -> Data {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecMatchLimit as String: kSecMatchLimitOne,
            kSecReturnData as String: true
        ]

        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)

        guard status != errSecItemNotFound else {
            throw SecureStoreError.notFound
        }
        guard status == errSecSuccess, let data = item as? Data else {
            throw SecureStoreError.unexpectedStatus(status)
        }
        return data
    }

    func delete(account: String) throws {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]

        let status = SecItemDelete(query as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw SecureStoreError.unexpectedStatus(status)
        }
    }
}
