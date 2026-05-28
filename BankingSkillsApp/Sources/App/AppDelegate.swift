import UIKit
import UserNotifications

final class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    private weak var sessionViewModel: SessionViewModel?

    func configure(sessionViewModel: SessionViewModel) {
        self.sessionViewModel = sessionViewModel
    }

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        UNUserNotificationCenter.current().delegate = self
        return true
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        sessionViewModel?.lockForBackgrounding()
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        sessionViewModel?.refreshSessionIfNeeded()
    }

    func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
        PushNotificationService.shared.storeDeviceToken(deviceToken)
    }
}
