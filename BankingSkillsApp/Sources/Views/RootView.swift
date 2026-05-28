import SwiftUI

struct RootView: View {
    @EnvironmentObject private var sessionViewModel: SessionViewModel

    var body: some View {
        Group {
            if !sessionViewModel.hasCompletedOnboarding {
                OnboardingView()
            } else if sessionViewModel.state.isAuthenticated {
                DashboardView()
            } else {
                LoginView()
            }
        }
    }
}
