import UIKit
import AVFoundation

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    /// Only used on iOS 12 and earlier. On iOS 13+ the window is created by SceneDelegate.
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Let Web Audio (tape playback, UI sounds) play even when the silent switch is on
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)

        if #available(iOS 13.0, *) {
            // Window comes from SceneDelegate (see UIApplicationSceneManifest in Info.plist)
        } else {
            // iOS 11-12 have no scenes and no foldable devices, so a fixed screen-sized window is fine here
            let window = UIWindow(frame: UIScreen.main.bounds)
            window.backgroundColor = .white
            window.rootViewController = ViewController()
            window.makeKeyAndVisible()
            self.window = window
        }
        return true
    }

    // Tells UIKit directly which class creates the window, so it does not depend on the class name in Info.plist.
    // (If no scene delegate is found, iOS shows a black screen with only the status bar.)
    @available(iOS 13.0, *)
    func application(_ application: UIApplication,
                     configurationForConnecting connectingSceneSession: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: "Default Configuration",
                                                 sessionRole: connectingSceneSession.role)
        configuration.delegateClass = SceneDelegate.self
        return configuration
    }
}
