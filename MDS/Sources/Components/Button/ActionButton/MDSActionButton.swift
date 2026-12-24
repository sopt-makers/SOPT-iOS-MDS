//
//  MDSActionButton.swift
//  MDS
//
//  Created by yungu0010 on 5/25/26.
//

import UIKit

public final class MDSActionButton: UIControl {

    // MARK: - Properties

    public var title: String? {
        didSet { updateAppearance() }
    }

    public var prefixIcon: MDSIcon? {
        didSet { updateAppearance() }
    }

    public var prefixIconTint: MDSIcon.Tint {
        didSet { updateAppearance() }
    }

    public var suffixIcon: MDSIcon? {
        didSet { updateAppearance() }
    }

    public var suffixIconTint: MDSIcon.Tint {
        didSet { updateAppearance() }
    }

    public override var isHighlighted: Bool {
        didSet { updateAppearance() }
    }

    public override var isEnabled: Bool {
        didSet { updateAppearance() }
    }

    private let variant: MDSActionButtonVariant
    private let size: MDSActionButtonSize

    // MARK: - Subviews

    private let contentStackView: UIStackView = {
        let view = UIStackView()
        view.axis = .horizontal
        view.alignment = .center
        view.isUserInteractionEnabled = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let prefixImageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        view.isHidden = true
        return view
    }()

    private let titleLabel: UILabel = {
        let view = UILabel()
        view.textAlignment = .center
        view.numberOfLines = 1
        return view
    }()

    private let suffixImageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        view.isHidden = true
        return view
    }()

    // MARK: - Init

    public init(
        variant: MDSActionButtonVariant = .primary,
        size: MDSActionButtonSize = .large,
        title: String? = nil,
        prefixIcon: MDSIcon? = nil,
        prefixIconTint: MDSIcon.Tint = .automatic,
        suffixIcon: MDSIcon? = nil,
        suffixIconTint: MDSIcon.Tint = .automatic
    ) {
        self.variant = variant
        if variant == .danger && size == .xsmall {
            assertionFailure("MDSActionButton: danger variant은 xsmall size를 지원하지 않습니다.")
            self.size = .small
        } else {
            self.size = size
        }
        self.title = title
        self.prefixIcon = prefixIcon
        self.prefixIconTint = prefixIconTint
        self.suffixIcon = suffixIcon
        self.suffixIconTint = suffixIconTint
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
        contentStackView.spacing = size.iconGap
        contentStackView.addArrangedSubview(prefixImageView)
        contentStackView.addArrangedSubview(titleLabel)
        contentStackView.addArrangedSubview(suffixImageView)
        addSubview(contentStackView)
    }

    private func setupLayout() {
        let iconSize = size.iconSize

        layer.cornerRadius = size.cornerRadius
        layer.masksToBounds = true

        titleLabel.setContentHuggingPriority(.required, for: .horizontal)

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: size.height),

            contentStackView.topAnchor.constraint(equalTo: topAnchor, constant: size.verticalPadding),
            contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -size.verticalPadding),
            contentStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentStackView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: size.horizontalPadding),
            contentStackView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -size.horizontalPadding),

            prefixImageView.widthAnchor.constraint(equalToConstant: iconSize),
            prefixImageView.heightAnchor.constraint(equalToConstant: iconSize),
            suffixImageView.widthAnchor.constraint(equalToConstant: iconSize),
            suffixImageView.heightAnchor.constraint(equalToConstant: iconSize),
        ])

        [
            contentStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: size.horizontalPadding),
            contentStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -size.horizontalPadding),
        ].forEach {
            $0.priority = .defaultHigh
            $0.isActive = true
        }
    }

    // MARK: - Appearance

    private func updateAppearance() {
        let color = MDSActionButtonColor<UIColor>(variant: variant, isHighlighted: isHighlighted, isEnabled: isEnabled)

        backgroundColor = color.background

        titleLabel.text = title ?? ""
        titleLabel.setTypography(size.typography, textColor: color.foreground)

        prefixImageView.setIcon(prefixIcon, tint: prefixIconTint, tintColor: color.foreground)
        suffixImageView.setIcon(suffixIcon, tint: suffixIconTint, tintColor: color.foreground)
    }
}
