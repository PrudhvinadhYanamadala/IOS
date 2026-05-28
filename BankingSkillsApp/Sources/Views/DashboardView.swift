import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var sessionViewModel: SessionViewModel
    @StateObject private var viewModel = DashboardViewModel()

    var body: some View {
        NavigationStack {
            List {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                }

                if let profile = sessionViewModel.state.profile {
                    Section {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Welcome, \(profile.displayName)")
                                .font(.title2.bold())
                            Text(profile.email)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                }

                Section("Accounts") {
                    ForEach(viewModel.accounts) { account in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(account.name)
                                    .font(.headline)
                                Text(account.maskedNumber)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(account.balance, format: .currency(code: account.currencyCode))
                                .font(.headline)
                        }
                    }
                }

                Section("Mobile Wallet") {
                    ForEach(viewModel.walletCards) { card in
                        HStack(spacing: 12) {
                            Image(systemName: "creditcard.fill")
                                .foregroundStyle(card.isDefault ? .green : .blue)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(card.nickname)
                                    .font(.headline)
                                Text("\(card.network) •••• \(card.lastFour)")
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            if card.isDefault {
                                Image(systemName: "checkmark.seal.fill")
                                    .foregroundStyle(.green)
                            }
                        }
                    }
                }

                Section("Recent Activity") {
                    ForEach(viewModel.transactions) { transaction in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(transaction.merchant)
                                    .font(.headline)
                                Text(transaction.status.rawValue.capitalized)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(transaction.amount, format: .currency(code: "USD"))
                                .foregroundStyle(transaction.amount < 0 ? .primary : .green)
                        }
                    }
                }
            }
            .navigationTitle("Dashboard")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        sessionViewModel.signOut()
                    } label: {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                    }
                    .accessibilityLabel("Sign out")
                }
            }
            .overlay {
                if let errorMessage = viewModel.errorMessage {
                    ContentUnavailableView("Unable to load", systemImage: "wifi.exclamationmark", description: Text(errorMessage))
                }
            }
            .task {
                if let accessToken = sessionViewModel.state.token?.accessToken {
                    viewModel.load(accessToken: accessToken)
                }
            }
        }
    }
}
