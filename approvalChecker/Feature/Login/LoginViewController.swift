//
//  loginViewController.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 23/02/26.
//

import UIKit

final class LoginViewController: UIViewController, UITextFieldDelegate {
    
    // MARK: UI
    private let signInLabel = UILabel()
    private let container = UIView()
    private let welcomeLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let imageView = UIImageView()
    private let emailField = UITextField()
    private let passwordField = UITextField()
    private let forgotLabel = UILabel()
    private let signInButton = UIButton(type: .system)
    private let bottomLabel = UILabel()
    private let signUpLabel = UILabel()
    private let togglePasswordButton = UIButton(type: .system)
    
    
    // MARK: Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupLayout()
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.dismissKeyboard))
        view.addGestureRecognizer(tap)
    }
    
    // MARK: Setup UI
    private func setupUI() {
        
        view.backgroundColor = AppColor.primaryBackground
        
        // Sign in (header text)
        signInLabel.text = "Sign in"
        signInLabel.textColor = AppColor.textWhite
        signInLabel.font = UIFont.poppins(.semiBold, size: 20)
        signInLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(signInLabel)
        
        // Container
        container.backgroundColor = AppColor.whiteBackground
        container.layer.cornerRadius = 40
        container.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        container.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(container)
        
        // Welcome
        welcomeLabel.text = "Welcome Back"
        welcomeLabel.textColor = AppColor.primaryBackground
        welcomeLabel.font = UIFont.poppins(.semiBold, size: 24)
        welcomeLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(welcomeLabel)
        
        subtitleLabel.text = "Hello there, sign in to continue"
        subtitleLabel.textColor = AppColor.textBlack
        subtitleLabel.font = UIFont.poppins(.regular, size: 12)
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(subtitleLabel)
        
        // imageView
        imageView.image = UIImage(named: "ic-key-login")
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        container.addSubview(imageView)
        
        // TextFields
        configureField(emailField, placeholder: "Text input")
        configureField(passwordField, placeholder: "Password")
        passwordField.isSecureTextEntry = true
        setupPasswordToggle()
        
        // Forgot
        forgotLabel.text = "Forgot your password?"
        forgotLabel.textColor = AppColor.textLightGrey
        forgotLabel.font = UIFont.poppins(.medium, size: 12)
        forgotLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(forgotLabel)
        
        // Button
        signInButton.setTitle("Sign in", for: .normal)
        signInButton.setTitleColor(AppColor.textWhite, for: .normal)
        signInButton.titleLabel?.font = UIFont.poppins(.medium, size: 16)
        signInButton.backgroundColor = AppColor.primaryBackground
        signInButton.layer.cornerRadius = 15
        signInButton.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(signInButton)
        
        // Bottom
        bottomLabel.text = "Don't have an account?"
        bottomLabel.font = UIFont.poppins(.medium, size: 12)
        bottomLabel.textColor = AppColor.textBlack
        bottomLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(bottomLabel)
        
        // signUp Label
        signUpLabel.text = "Sign Up"
        signUpLabel.font = UIFont.poppins(.semiBold, size: 12)
        signUpLabel.textColor = AppColor.primaryBackground
        signUpLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(signUpLabel)
        
        signInButton.addTarget(self, action: #selector(handleSignIn), for: .touchUpInside)
    }
    
    private func configureField(_ tf: UITextField, placeholder: String) {
        tf.placeholder = placeholder
        tf.attributedPlaceholder = NSAttributedString(
            string: placeholder,
            attributes: [NSAttributedString.Key.foregroundColor: AppColor.textLightGrey,
                         NSAttributedString.Key.font: UIFont.poppins(.medium, size: 14)]
        )
        tf.backgroundColor = .white
        tf.textColor = AppColor.textBlack
        tf.font = UIFont.poppins(.medium, size: 14)
        tf.layer.cornerRadius = 14
        tf.layer.borderWidth = 1
        tf.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.25).cgColor
        tf.setLeftPaddingPoints(16)
        tf.translatesAutoresizingMaskIntoConstraints = false
        tf.returnKeyType = .done
        tf.delegate = self
        container.addSubview(tf)
    }
    
    
    // MARK: Layout
    private func setupLayout() {
        
        NSLayoutConstraint.activate([
            
            // Header text
            signInLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 0),
            signInLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 56),
            
            // Container
            container.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            container.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            container.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            container.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // Welcome
            welcomeLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 32),
            welcomeLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 24),
            
            subtitleLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 6),
            subtitleLabel.leadingAnchor.constraint(equalTo: welcomeLabel.leadingAnchor),
            
            // imageView
            imageView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 32),
            imageView.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 213),
            imageView.heightAnchor.constraint(equalToConstant: 165),
            
            // Email
            emailField.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 32),
            emailField.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 24),
            emailField.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -24),
            emailField.heightAnchor.constraint(equalToConstant: 44),
            
            // Password
            passwordField.topAnchor.constraint(equalTo: emailField.bottomAnchor, constant: 20),
            passwordField.leadingAnchor.constraint(equalTo: emailField.leadingAnchor),
            passwordField.trailingAnchor.constraint(equalTo: emailField.trailingAnchor),
            passwordField.heightAnchor.constraint(equalToConstant: 44),
            
            // Forgot
            forgotLabel.topAnchor.constraint(equalTo: passwordField.bottomAnchor, constant: 12),
            forgotLabel.trailingAnchor.constraint(equalTo: passwordField.trailingAnchor),
            
            // Button
            signInButton.topAnchor.constraint(equalTo: forgotLabel.bottomAnchor, constant: 40),
            signInButton.leadingAnchor.constraint(equalTo: emailField.leadingAnchor),
            signInButton.trailingAnchor.constraint(equalTo: emailField.trailingAnchor),
            signInButton.heightAnchor.constraint(equalToConstant: 44),
            
            // Bottom
            bottomLabel.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50),
            bottomLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 110),
            
            //signUp Lable
            signUpLabel.topAnchor.constraint(equalTo: bottomLabel.topAnchor),
            signUpLabel.leadingAnchor.constraint(equalTo: bottomLabel.trailingAnchor, constant: 11.5)
        ])
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    private func setupPasswordToggle() {
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 44, height: 52))
        
        togglePasswordButton.setImage(UIImage(systemName: "eye.slash"), for: .normal)
        togglePasswordButton.tintColor = .gray
        togglePasswordButton.frame = CGRect(x: 12, y: 18, width: 18, height: 18)
        
        togglePasswordButton.addTarget(self,
                                       action: #selector(togglePasswordVisibility),
                                       for: .touchUpInside)
        
        containerView.addSubview(togglePasswordButton)
        
        passwordField.rightView = containerView
        passwordField.rightViewMode = .always
    }
    
    @objc private func togglePasswordVisibility() {
        
        let wasFirstResponder = passwordField.isFirstResponder
        let currentText = passwordField.text
        
        passwordField.resignFirstResponder()
        passwordField.isSecureTextEntry.toggle()
        passwordField.text = currentText
        
        let imageName = passwordField.isSecureTextEntry ? "eye.slash" : "eye"
        togglePasswordButton.setImage(UIImage(systemName: imageName), for: .normal)
        
        if wasFirstResponder {
            passwordField.becomeFirstResponder()
        }
    }
    
    @objc private func handleSignIn() {
        let dashboard = DashboardViewController()
        navigationController?.pushViewController(dashboard, animated: true)
    }
}



extension UITextField {
    func setLeftPaddingPoints(_ amount: CGFloat) {
        let padding = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: 50))
        leftView = padding
        leftViewMode = .always
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
}
