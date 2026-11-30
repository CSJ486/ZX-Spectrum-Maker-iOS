import UIKit

/// Creates the app window from a scene (iOS 13+). Scene-based windows are what let the app
/// resize with the device pose on iPhone Duo (closed / open / partly folded), Split View and iPad multitasking.
@available(iOS 13.0, *)
class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: windowScene)   // not UIScreen.main.bounds: the size follows the scene
        window.backgroundColor = .white
        window.rootViewController = ViewController()
        window.makeKeyAndVisible()
        self.window = window
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Safety net: make sure the window is visible again after the fold/unfold or app switch
        window?.makeKeyAndVisible()
    }
}
