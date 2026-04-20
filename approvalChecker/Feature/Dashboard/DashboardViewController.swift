//
//  DashboardViewController.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 24/02/26.
//

import UIKit

final class DashboardViewController: UIViewController {

    // MARK: - Properties
    
    private let lightBG = UIColor(red: 242/255, green: 242/255, blue: 246/255, alpha: 1)
    
    private let gradientLayer = CAGradientLayer()
    
    // MARK: - UI
    
    private let headerView = UIView()
    private let avatarImage = UIImageView()
    private let greetingLabel = UILabel()
    private let bellButton = UIButton(type: .system)
    private let badgeLabel = UILabel()
    
    private let containerView = UIView()
    private let profileCard = UIView()
    
    private let nameLabel = UILabel()
    private let companyLabel = UILabel()
    private let roleLabel = UILabel()
    private let statusLabel = UILabel()
    
    private let stackMenu = UIStackView()
    private let bottomBar = BottomBarView()

    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupLayout()
        setupGradient()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        gradientLayer.frame = profileCard.bounds
        gradientLayer.cornerRadius = 16
        
        setupBackgroundShapes()
    }

    // MARK: - Setup UI
    
    private func setupUI() {
        view.backgroundColor = lightBG
        
        // HEADER
        headerView.backgroundColor = AppColor.primaryBackground
        headerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headerView)
        
        avatarImage.image = UIImage(named: "ic-image-profile")
        avatarImage.layer.cornerRadius = 25
        avatarImage.clipsToBounds = true
        avatarImage.translatesAutoresizingMaskIntoConstraints = false
        avatarImage.backgroundColor = .red
        headerView.addSubview(avatarImage)
        
        greetingLabel.text = "Hi, Roy Andrea"
        greetingLabel.textColor = AppColor.textWhite
        greetingLabel.font = UIFont.poppins(.medium, size: 16)
        greetingLabel.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(greetingLabel)
        
        bellButton.setImage(UIImage(systemName: "bell.fill"), for: .normal)
        bellButton.tintColor = .white
        bellButton.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(bellButton)
        
        badgeLabel.text = "3"
        badgeLabel.textColor = .white
        badgeLabel.backgroundColor = .systemRed
        badgeLabel.font = .systemFont(ofSize: 12, weight: .bold)
        badgeLabel.textAlignment = .center
        badgeLabel.layer.cornerRadius = 10
        badgeLabel.clipsToBounds = true
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(badgeLabel)
        
        // CONTAINER
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 40
        containerView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        containerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(containerView)
        
        // PROFILE CARD
        profileCard.layer.cornerRadius = 16
        profileCard.clipsToBounds = true
        profileCard.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(profileCard)
        
        profileCard.layer.insertSublayer(gradientLayer, at: 0)
        
        // TEXT
        nameLabel.text = "Roy Andrea"
        nameLabel.textColor = AppColor.textWhite
        nameLabel.font = UIFont.poppins(.medium, size: 24)
        
        companyLabel.text = "PT. Toyota Uruguay"
        companyLabel.textColor = AppColor.textWhite
        companyLabel.font = UIFont.poppins(.regular, size: 14)
        
        roleLabel.text = "Director 12345"
        roleLabel.textColor = AppColor.textWhite
        roleLabel.font = UIFont.poppins(.regular, size: 16)
        
        statusLabel.text = "Active"
        statusLabel.textColor = AppColor.textWhite
        statusLabel.font = UIFont.poppins(.semiBold, size: 20)
        
        [nameLabel, companyLabel, roleLabel, statusLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            profileCard.addSubview($0)
        }
        
        // MENU STACK
        stackMenu.axis = .horizontal
        stackMenu.spacing = 20
        stackMenu.distribution = .fillEqually
        stackMenu.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(stackMenu)
        
        let makerMenu = makeMenu(icon: "ic-maker", title: "Maker", color: .systemIndigo)
        let checkerMenu = makeMenu(icon: "ic-checker", title: "Checker", color: .systemPink)
        let historyMenu = makeMenu(icon: "ic-history", title: "History", color: .systemBlue)

        stackMenu.addArrangedSubview(makerMenu)
        stackMenu.addArrangedSubview(checkerMenu)
        stackMenu.addArrangedSubview(historyMenu)
        
        // Bottom Bar
        bottomBar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomBar)
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(openChecker))
        checkerMenu.addGestureRecognizer(tap)
        checkerMenu.isUserInteractionEnabled = true
    }

    // MARK: - Layout
    
    private func setupLayout() {
        NSLayoutConstraint.activate([
            
            headerView.topAnchor.constraint(equalTo: view.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 200),

            avatarImage.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            avatarImage.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 24),
            avatarImage.widthAnchor.constraint(equalToConstant: 50),
            avatarImage.heightAnchor.constraint(equalToConstant: 50),

            greetingLabel.centerYAnchor.constraint(equalTo: avatarImage.centerYAnchor),
            greetingLabel.leadingAnchor.constraint(equalTo: avatarImage.trailingAnchor, constant: 16),

            bellButton.centerYAnchor.constraint(equalTo: avatarImage.centerYAnchor),
            bellButton.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -24),
            
            badgeLabel.topAnchor.constraint(equalTo: bellButton.topAnchor, constant: -6),
            badgeLabel.trailingAnchor.constraint(equalTo: bellButton.trailingAnchor, constant: 6),
            badgeLabel.widthAnchor.constraint(equalToConstant: 20),
            badgeLabel.heightAnchor.constraint(equalToConstant: 20),
            
            bottomBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomBar.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bottomBar.heightAnchor.constraint(equalToConstant: 100),
            
            containerView.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -50),
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomBar.topAnchor),
            
            profileCard.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 24),
            profileCard.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 24),
            profileCard.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -24),
            profileCard.heightAnchor.constraint(equalToConstant: 204),
            
            nameLabel.topAnchor.constraint(equalTo: profileCard.topAnchor, constant: 24),
            nameLabel.leadingAnchor.constraint(equalTo: profileCard.leadingAnchor, constant: 24),
            
            companyLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 16),
            companyLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            
            roleLabel.topAnchor.constraint(equalTo: companyLabel.bottomAnchor, constant: 12),
            roleLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            
            statusLabel.bottomAnchor.constraint(equalTo: profileCard.bottomAnchor, constant: -24),
            statusLabel.trailingAnchor.constraint(equalTo: profileCard.trailingAnchor, constant: -24),
            
            stackMenu.topAnchor.constraint(equalTo: profileCard.bottomAnchor, constant: 40),
            stackMenu.leadingAnchor.constraint(equalTo: profileCard.leadingAnchor),
            stackMenu.trailingAnchor.constraint(equalTo: profileCard.trailingAnchor),
            stackMenu.heightAnchor.constraint(equalToConstant: 120),
        ])
    }

    // MARK: - Gradient
    
    private func setupGradient() {
        gradientLayer.colors = [
            UIColor(red: 43/255, green: 53/255, blue: 130/255, alpha: 1).cgColor,
            UIColor(red: 44/255, green: 120/255, blue: 220/255, alpha: 1).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1, y: 0.5)
    }
    
    // MARK: - Background Shapes
    private func setupBackgroundShapes() {
        
        profileCard.layer.sublayers?
            .filter { $0.name == "shapeLayer" }
            .forEach { $0.removeFromSuperlayer() }
        
        let leftCircle = CAShapeLayer()
        leftCircle.name = "shapeLayer"
        let leftPath = UIBezierPath(
            ovalIn: CGRect(
                x: -profileCard.bounds.width * 0.4,
                y: profileCard.bounds.height * 0.1,
                width: profileCard.bounds.width,
                height: profileCard.bounds.width
            )
        )
        leftCircle.path = leftPath.cgPath
        leftCircle.fillColor = UIColor(red: 36/255, green: 35/255, blue: 120/255, alpha: 1).cgColor
        profileCard.layer.insertSublayer(leftCircle, above: gradientLayer)
        
        let rightCircle = CAShapeLayer()
        rightCircle.name = "shapeLayer"
        let rightPath = UIBezierPath(
            ovalIn: CGRect(
                x: profileCard.bounds.width * 0.6,
                y: -profileCard.bounds.height * 0.2,
                width: profileCard.bounds.width * 0.8,
                height: profileCard.bounds.width * 0.8
            )
        )
        rightCircle.path = rightPath.cgPath
        rightCircle.fillColor = UIColor(red: 90/255, green: 170/255, blue: 255/255, alpha: 0.5).cgColor
        profileCard.layer.insertSublayer(rightCircle, above: gradientLayer)
    }
    
    // MARK: - Menu Builder
    
    private func makeMenu(icon: String, title: String, color: UIColor) -> UIView {
        let container = UIView()
        container.backgroundColor = .white
        container.layer.cornerRadius = 16
        container.layer.shadowColor = UIColor.black.cgColor
        container.layer.shadowOpacity = 0.1
        container.layer.shadowOffset = CGSize(width: 0, height: 4)
        container.layer.shadowRadius = 8
        
        let image = UIImageView(image: UIImage(named: icon))
        image.tintColor = color
        image.translatesAutoresizingMaskIntoConstraints = false
        
        let label = UILabel()
        label.text = title
        label.textAlignment = .center
        label.font = UIFont.poppins(.medium, size: 12)
        label.textColor = AppColor.textGrey
        label.translatesAutoresizingMaskIntoConstraints = false
        
        container.addSubview(image)
        container.addSubview(label)
        
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: 100),
            container.widthAnchor.constraint(equalToConstant: 100),
    
            image.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            image.topAnchor.constraint(equalTo: container.topAnchor, constant: 24),
            image.heightAnchor.constraint(equalToConstant: 28),
            image.widthAnchor.constraint(equalToConstant: 28),
            
            label.topAnchor.constraint(equalTo: image.bottomAnchor, constant: 25),
            label.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])
        
        return container
    }
    
    @objc private func openChecker() {
        let vc = ListCheckerViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}
