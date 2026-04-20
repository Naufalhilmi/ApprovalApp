//
//  BaseViewController.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 23/02/26.
//

import UIKit

class BaseViewController: UIViewController {

    func showLoading(_ show: Bool) {
        print(show ? "Loading..." : "Stop Loading")
    }

    func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(.init(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
