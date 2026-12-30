//
//  MDSFloatingButton.swift
//  MDS
//
//  Created by yungu0010 on 5/31/26.
//

import UIKit

public final class MDSFloatingButton: UIControl {

    // MARK: - Properties

    public var icon: MDSIcon? {
        didSet { updateAppearance() }
    }

    public var iconTint: MDSIcon.Tint {
        didSet { updateAppearance() }
    }

    public var label: String? {
        didSet { updateAppearance() }
    }

    public override var isHighlighted: Bool {
        didSet { updateAppearance() }
    }

    public override var isEnabled: Bool {
        didSet { updateAppearance() }
    }

    private let size: Size

    // MARK: - Subviews

    private let contentStackView: UIStackView = {
        let view = UIStackView()
        view.axis = .horizontal
        view.alignment = .center
        view.isUserInteractionEnabled = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let iconImageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()

    private let titleLabel: UILabel = {
        let view = UILabel()
        view.numberOfLines = 1
        return view
    }()

    // MARK: - Init

    public init(
        size: Size = .default,
        icon: MDSIcon? = nil,
        iconTint: MDSIcon.Tint = .automatic,
        label: String? = nil
    ) {
        self.size = size
        self.icon = icon
        self.iconTint = iconTint
        self.label = label
        super.init(frame: .zero)
        setup()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError() }

    // MARK: - Setup

    private func setup() {
        setupHierarchy()
        setupLayout()
        updateAppearance()
    }

    private func setupHierarchy() {
        layer.cornerRadius = size.cornerRadius
        layer.masksToBounds = true

        contentStackView.spacing = size.iconGap
        contentStackView.addArrangedSubview(iconImageView)
        contentStackView.addArrangedSubview(titleLabel)
        addSubview(contentStackView)
    }

    private func setupLayout() {
        let iconSize = size.iconSize

        titleLabel.setContentHuggingPriority(.required, for: .horizontal)

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: size.height),

            contentStackView.topAnchor.constraint(equalTo: topAnchor, constant: size.verticalPadding),
            contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -size.verticalPadding),
            contentStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentStackView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: size.horizontalPadding),
            contentStackView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -size.horizontalPadding),

            iconImageView.widthAnchor.constraint(equalToConstant: iconSize),
            iconImageView.heightAnchor.constraint(equalToConstant: iconSize),
        ])

        [
            contentStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: size.horizontalPadding),
            contentStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -size.horizontalPadding),
        ].forEach {
            $0.priority = .defaultHigh
            $0.isActive = true
        }

        if size == .default {
            NSLayoutConstraint.activate([
                widthAnchor.constraint(equalToConstant: size.height),
            ])
        }
    }

    // MARK: - Appearance

    private func updateAppearance() {
        let color = MDSFloatingButtonColor<UIColor>(isHighlighted: isHighlighted, isEnabled: isEnabled)

        backgroundColor = color.background
        iconImageView.setIcon(icon, tint: iconTint, tintColor: color.foreground)

        let hasLabel = !(label?.isEmpty ?? true)
        titleLabel.isHidden = (size == .default) || !hasLabel

        titleLabel.text = label ?? ""
        titleLabel.setTypography(size.typography, textColor: color.foreground)
    }
}
