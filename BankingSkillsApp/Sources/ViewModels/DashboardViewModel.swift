import Combine
import Foundation

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published private(set) var accounts: [Account] = []
    @Published private(set) var walletCards: [WalletCard] = []
    @Published private(set) var transactions: [Transaction] = []
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?

    private let apiClient: APIClientProtocol
    private var cancellables = Set<AnyCancellable>()

    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
    }

    func load(accessToken: String) {
        isLoading = true
        errorMessage = nil

        apiClient.fetchDashboard(accessToken: accessToken)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] payload in
                self?.accounts = payload.accounts
                self?.walletCards = payload.walletCards
                self?.transactions = payload.transactions
            }
            .store(in: &cancellables)
    }
}
