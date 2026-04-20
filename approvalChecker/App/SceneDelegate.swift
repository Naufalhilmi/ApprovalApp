//
//  SceneDelegate.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 23/02/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }

        let window = UIWindow(windowScene: windowScene)
        AppCoordinator(window: window).start()
        self.window = window
    }
}

