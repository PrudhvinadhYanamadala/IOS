import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var sessionViewModel: SessionViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Spacer()

            Image(systemName: "lock.shield.fill")
                .font(.system(size: 56))
                .foregroundStyle(.green)

            VStack(alignment: .leading, spacing: 10) {
                Text("Secure mobile banking")
                    .font(.largeTitle.bold())
                Text("Review accounts, manage wallet cards, and keep sessions protected with secure storage.")
                    .font(.body)
                    .foregroundStyle(.secondary)
            }

            VStack(spacing: 14) {
                OnboardingRow(icon: "key.fill", title: "Token-based sign in")
                OnboardingRow(icon: "creditcard.fill", title: "Wallet-ready card controls")
                OnboardingRow(icon: "bell.badge.fill", title: "Push notification opt-in")
            }

            Spacer()

            Button {
                sessionViewModel.completeOnboarding()
            } label: {
                Label("Continue", systemImage: "arrow.right.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding(24)
    }
}

private struct OnboardingRow: View {
    let icon: String
    let title: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .frame(width: 28)
                .foregroundStyle(.blue)
            Text(title)
                .font(.headline)
            Spacer()
        }
        .padding()
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 8))
    }
}
