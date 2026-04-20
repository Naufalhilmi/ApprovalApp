//
//  BottomBarView.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 25/02/26.
//

import UIKit

final class BottomBarView: UIView {
    
    // MARK: - UI
    
    private let stack = UIStackView()
    private var items: [AnimatedTabItemView] = []
    private var selectedIndex = 0
    
    var onTabChanged: ((Int) -> Void)?
    
    // MARK: - Init
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        
        backgroundColor = AppColor.whiteBackground
        
        stack.axis = .horizontal
        stack.distribution = .fillEqually   // 🔥 SLOT FIX
        stack.alignment = .fill
        stack.spacing = 0
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            stack.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -12),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            heightAnchor.constraint(equalToConstant: 80)
        ])
        
        createItems()
    }
    
    // MARK: - Create Tabs
    
    private func createItems() {
        
        let data = [
            ("ic-home", "Home"),
            ("ic-search", "Search"),
            ("ic-message", "Message"),
            ("ic-setting", "Setting")
        ]
        
        for (index, item) in data.enumerated() {
            
            // 🔥 WRAPPER SLOT (BIAR LAYOUT STABIL)
            let wrapper = UIView()
            wrapper.translatesAutoresizingMaskIntoConstraints = false
            
            let tab = AnimatedTabItemView(icon: item.0, title: item.1)
            tab.translatesAutoresizingMaskIntoConstraints = false
            
            wrapper.addSubview(tab)
            
            NSLayoutConstraint.activate([
                tab.topAnchor.constraint(equalTo: wrapper.topAnchor),
                tab.bottomAnchor.constraint(equalTo: wrapper.bottomAnchor),
                tab.leadingAnchor.constraint(equalTo: wrapper.leadingAnchor),
                tab.trailingAnchor.constraint(equalTo: wrapper.trailingAnchor),
            ])
            
            tab.tapAction = { [weak self] in
                self?.select(index: index)
            }
            
            items.append(tab)
            stack.addArrangedSubview(wrapper)
        }
        
        // Default Home Active
        selectedIndex = 0
        for (i, item) in items.enumerated() {
            item.setActive(i == 0, animated: false)
        }
    }
    
    // MARK: - Selection
    
    private func select(index: Int) {
        
        guard index != selectedIndex else { return }
        
        selectedIndex = index
        
        for (i, item) in items.enumerated() {
            item.setActive(i == index, animated: true)
        }
        
        onTabChanged?(index)
    }
}


