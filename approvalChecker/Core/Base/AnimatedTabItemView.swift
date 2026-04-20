//
//  AnimatedTabItemView.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 25/02/26.
//

import UIKit

final class AnimatedTabItemView: UIControl {
    
    // MARK: - UI
    
    private let contentView = UIView()
    private let iconImageView = UIImageView()
    private let titleLabel = UILabel()
    private let stack = UIStackView()
    
    // MARK: - Constraint
    
    private var contentWidthConstraint: NSLayoutConstraint!
    
    // MARK: - Callback
    
    var tapAction: (() -> Void)?
    
    // MARK: - Size
    
    private let collapsedWidth: CGFloat = 44
    private let expandedWidth: CGFloat = 120
    
    // MARK: - Init
    
    init(icon: String, title: String) {
        super.init(frame: .zero)
        setupUI(icon: icon, title: title)
        setActive(false, animated: false)
        addTarget(self, action: #selector(didTap), for: .touchUpInside)
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    // MARK: - Setup UI
    
    private func setupUI(icon: String, title: String) {
        
        translatesAutoresizingMaskIntoConstraints = false
        heightAnchor.constraint(equalToConstant: 60).isActive = true
        
        // Jangan kasih width constraint di parent!
        isUserInteractionEnabled = true
        
        // Capsule
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.layer.cornerRadius = 22
        contentView.backgroundColor = .clear
        addSubview(contentView)
        
        contentWidthConstraint = contentView.widthAnchor.constraint(equalToConstant: collapsedWidth)
        
        NSLayoutConstraint.activate([
            contentView.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentView.centerYAnchor.constraint(equalTo: centerYAnchor),
            contentView.heightAnchor.constraint(equalToConstant: 44),
            contentWidthConstraint
        ])
        
        // Icon
        iconImageView.image = UIImage(named: icon)
        iconImageView.tintColor = .gray
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.widthAnchor.constraint(equalToConstant: 20).isActive = true
        iconImageView.heightAnchor.constraint(equalToConstant: 20).isActive = true
        
        // Title
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 14, weight: .medium)
        titleLabel.textColor = .white
        titleLabel.alpha = 0
        
        // Stack
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        stack.addArrangedSubview(iconImageView)
        stack.addArrangedSubview(titleLabel)
        
        contentView.addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }
    
    // MARK: - Tap
    @objc private func didTap() {
        tapAction?()
    }
    
    // MARK: - Animation
    
    func setActive(_ active: Bool, animated: Bool) {

        let changes = {
            if active {
                self.contentView.backgroundColor = AppColor.primaryBackground
                self.iconImageView.tintColor = .white
                self.titleLabel.alpha = 1
                self.contentWidthConstraint.constant = self.expandedWidth
            } else {
                self.contentView.backgroundColor = .clear
                self.iconImageView.tintColor = .gray
                self.titleLabel.alpha = 0
                self.contentWidthConstraint.constant = self.collapsedWidth
            }

            // 🔥 INI YANG PENTING
            self.superview?.layoutIfNeeded()
            self.layoutIfNeeded()
        }

        if animated {
            UIView.animate(
                withDuration: 0.3,
                delay: 0,
                usingSpringWithDamping: 0.85,
                initialSpringVelocity: 0.7,
                options: [.curveEaseInOut],
                animations: changes
            )
        } else {
            changes()
        }
    }
}
