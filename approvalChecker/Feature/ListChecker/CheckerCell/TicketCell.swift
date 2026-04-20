//
//  TicketCell.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 04/03/26.
//

import UIKit

final class TicketCell: UITableViewCell {

    static let identifier = "TicketCell"

    // MARK: - Views

    private let cardView = UIView()

    private let ticketLabel = UILabel()
    private let statusLabel = UILabel()

    private let requestDateTitle = UILabel()
    private let requesterTitle = UILabel()
    private let approverTitle = UILabel()

    private let requestDateValue = UILabel()
    private let requesterValue = UILabel()
    private let approverValue = UILabel()

    private let seeDetailButton = UIButton()

    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        selectionStyle = .none
        backgroundColor = .clear

        setupUI()
        setupLayout()
    }

    required init?(coder: NSCoder) { fatalError() }
}

private extension TicketCell {

    func setupUI() {

        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 16
        cardView.translatesAutoresizingMaskIntoConstraints = false

        // Title
        ticketLabel.font = UIFont.poppins(.semiBold, size: 16)

        statusLabel.font = UIFont.poppins(.semiBold, size: 16)

        // Left titles
        [requestDateTitle, requesterTitle, approverTitle].forEach {
            $0.font = UIFont.poppins(.medium, size: 12)
            $0.textColor = AppColor.textGrey
        }

        requestDateTitle.text = "Request Date"
        requesterTitle.text = "Requester"
        approverTitle.text = "Approver"

        // Right values
        [requestDateValue, requesterValue, approverValue].forEach {
            $0.font = UIFont.poppins(.medium, size: 12)
            $0.textColor = AppColor.textLightPurple
            $0.textAlignment = .right
        }

        // Button
        seeDetailButton.setTitle("See Detail", for: .normal)
        seeDetailButton.setTitleColor(AppColor.primaryBackground, for: .normal)
        seeDetailButton.titleLabel?.font = UIFont.poppins(.medium, size: 12)

        contentView.addSubview(cardView)

        [
            ticketLabel,
            statusLabel,
            requestDateTitle,
            requesterTitle,
            approverTitle,
            requestDateValue,
            requesterValue,
            approverValue,
            seeDetailButton
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            cardView.addSubview($0)
        }
    }
}

private extension TicketCell {

    func setupLayout() {

        NSLayoutConstraint.activate([

            // Card
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),

            // Header
            ticketLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            ticketLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),

            statusLabel.centerYAnchor.constraint(equalTo: ticketLabel.centerYAnchor),
            statusLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            // Request Date
            requestDateTitle.topAnchor.constraint(equalTo: ticketLabel.bottomAnchor, constant: 16),
            requestDateTitle.leadingAnchor.constraint(equalTo: ticketLabel.leadingAnchor),

            requestDateValue.centerYAnchor.constraint(equalTo: requestDateTitle.centerYAnchor),
            requestDateValue.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            // Requester
            requesterTitle.topAnchor.constraint(equalTo: requestDateTitle.bottomAnchor, constant: 8),
            requesterTitle.leadingAnchor.constraint(equalTo: ticketLabel.leadingAnchor),

            requesterValue.centerYAnchor.constraint(equalTo: requesterTitle.centerYAnchor),
            requesterValue.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            // Approver
            approverTitle.topAnchor.constraint(equalTo: requesterTitle.bottomAnchor, constant: 8),
            approverTitle.leadingAnchor.constraint(equalTo: ticketLabel.leadingAnchor),

            approverValue.centerYAnchor.constraint(equalTo: approverTitle.centerYAnchor),
            approverValue.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            // Button
            seeDetailButton.topAnchor.constraint(equalTo: approverValue.bottomAnchor, constant: 12),
            seeDetailButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            seeDetailButton.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16)
        ])
    }
}

extension TicketCell {

    func configure(with ticket: Ticket) {

        ticketLabel.text = ticket.id
        requestDateValue.text = ticket.requestDate
        requesterValue.text = ticket.requester
        approverValue.text = ticket.approver

        statusLabel.text = ticket.status

        if ticket.status == "Pending" {
            statusLabel.textColor = UIColor.systemOrange.withAlphaComponent(0.5)
        } else {
            statusLabel.textColor = AppColor.primaryBackground
        }
    }
}
