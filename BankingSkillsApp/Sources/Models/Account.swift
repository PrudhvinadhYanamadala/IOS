import Foundation

struct Account: Codable, Identifiable, Equatable {
    let id: String
    let name: String
    let maskedNumber: String
    let balance: Decimal
    let currencyCode: String
}

struct WalletCard: Codable, Identifiable, Equatable {
    let id: String
    let network: String
    let nickname: String
    let lastFour: String
    let isDefault: Bool
}

struct Transaction: Codable, Identifiable, Equatable {
    let id: String
    let merchant: String
    let amount: Decimal
    let postedAt: Date
    let status: TransactionStatus
}

enum TransactionStatus: String, Codable {
    case posted
    case pending
    case declined
}

struct DashboardPayload: Codable, Equatable {
    let accounts: [Account]
    let walletCards: [WalletCard]
    let transactions: [Transaction]
}
