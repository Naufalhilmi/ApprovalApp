//
//  ListCheckerViewController.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 04/03/26.
//

import UIKit

class ListCheckerViewController: UIViewController {
    // MARK: - UI

    private let headerView = UIView()
    private let backButton = UIButton()
    private let titleLabel = UILabel()
    private let searchButton = UIButton()

    private let categoryCollectionView: UICollectionView
    private let tableView = UITableView()

    // MARK: - Data

    private var categories: [String] = ["Finance","HR","IT Team","Staff"]
    private var selectedCategory = 0

    private var tickets: [Ticket] = [
        Ticket(id: "Ticket 001", requestDate: "30/10/2025", requester: "Roy Andrea", approver: "-", status: "Pending"),
        Ticket(id: "Ticket 002", requestDate: "30/10/2025", requester: "Roy Andrea", approver: "-", status: "Pending"),
        Ticket(id: "Ticket 003", requestDate: "30/10/2025", requester: "Roy Andrea", approver: "John Evans", status: "Approved")
    ]

    // MARK: - Init

    init() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        layout.estimatedItemSize = CGSize(width: 100, height: 44)
        layout.sectionInset = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)

        categoryCollectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor.systemGroupedBackground

        setupHeader()
        setupCategory()
        setupTable()
        setupLayout()
    }
}

private extension ListCheckerViewController {

    func setupHeader() {

        headerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headerView)

        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.tintColor = .black
        backButton.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.text = "List Request"
        titleLabel.font = UIFont.poppins(.semiBold, size: 20)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        searchButton.setImage(UIImage(named: "ic-search"), for: .normal)
        searchButton.tintColor = .black
        searchButton.translatesAutoresizingMaskIntoConstraints = false

        headerView.addSubview(backButton)
        headerView.addSubview(titleLabel)
        headerView.addSubview(searchButton)
        
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
    }
    
    @objc private func backTapped() {
        navigationController?.popViewController(animated: true)
    }
}

private extension ListCheckerViewController {

    func setupCategory() {

        categoryCollectionView.backgroundColor = .clear
        categoryCollectionView.showsHorizontalScrollIndicator = false
        categoryCollectionView.translatesAutoresizingMaskIntoConstraints = false

        categoryCollectionView.register(CategoryCell.self, forCellWithReuseIdentifier: "CategoryCell")

        categoryCollectionView.delegate = self
        categoryCollectionView.dataSource = self

        view.addSubview(categoryCollectionView)

        DispatchQueue.main.async {
            self.categoryCollectionView.reloadData()
            self.categoryCollectionView.scrollToItem(
                at: IndexPath(item: 0, section: 0),
                at: .centeredHorizontally,
                animated: false
            )
        }
    }
}

private extension ListCheckerViewController {

    func setupTable() {

        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear

        tableView.register(TicketCell.self, forCellReuseIdentifier: "TicketCell")

        tableView.delegate = self
        tableView.dataSource = self

        view.addSubview(tableView)
    }
}

private extension ListCheckerViewController {

    func setupLayout() {

        NSLayoutConstraint.activate([

            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 60),

            backButton.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 24),
            backButton.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),
            
            titleLabel.leadingAnchor.constraint(equalTo: backButton.trailingAnchor, constant: 16),
            titleLabel.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),

            searchButton.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -24),
            searchButton.centerYAnchor.constraint(equalTo: headerView.centerYAnchor),

            categoryCollectionView.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 12),
            categoryCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            categoryCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            categoryCollectionView.heightAnchor.constraint(equalToConstant: 44),

            tableView.topAnchor.constraint(equalTo: categoryCollectionView.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)

        ])
    }
}

extension ListCheckerViewController: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tickets.count
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        160
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "TicketCell", for: indexPath) as! TicketCell
        cell.configure(with: tickets[indexPath.row])
        return cell
    }
}

extension ListCheckerViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        categories.count
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(
               withReuseIdentifier: "CategoryCell",
               for: indexPath
           ) as! CategoryCell

           let category = categories[indexPath.item]
           let isSelected = indexPath.item == selectedCategory

           cell.configure(title: category, isSelected: isSelected)

           return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        selectedCategory = indexPath.item
        
        UIView.animate(withDuration: 0.25) {
            collectionView.reloadData()
        }
    }
}

