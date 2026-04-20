//
//  AppCoordinator.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 23/02/26.
//

import UIKit

final class AppCoordinator {

    private let window: UIWindow
    private let navigationController = UINavigationController()

    init(window: UIWindow) {
        self.window = window
    }

    func start() {

        let nav = UINavigationController(
            rootViewController: LoginViewController()
        )

        nav.setNavigationBarHidden(true, animated: false)

        window.rootViewController = nav
        window.makeKeyAndVisible()
    }
}
