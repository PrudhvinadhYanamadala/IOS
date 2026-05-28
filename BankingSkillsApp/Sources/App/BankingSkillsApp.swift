import SwiftUI

@main
struct BankingSkillsApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var sessionViewModel = SessionViewModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(sessionViewModel)
                .onAppear {
                    appDelegate.configure(sessionViewModel: sessionViewModel)
                }
        }
    }
}
