//
//  MDSTextButton.swift
//  MDS
//
//  Created by 최주리 on 6/3/26.
//

import UIKit

public final class MDSTextButton: UIControl {
    
    // MARK: - Properties
    
    public override var isEnabled: Bool {
        didSet { updateAppearance() }
    }
    
    public override var isHighlighted: Bool {
        didSet { updateAppearance() }
    }

    public var title: String {
        didSet { updateAppearance() }
    }

    public var titleColor: UIColor? {
        didSet { updateAppearance() }
    }

    private var color: MDSTextButtonColor<UIColor> {
        .init(
            variant: variant,
            isEnabled: isEnabled,
            isHighlighted: isHighlighted,
            customForeground: titleColor
        )
    }

    private let variant: MDSTextButtonVariant
    private let size: MDSTextButtonSize
    private let icon: MDSIcon?

    // MARK: - Subviews

    private let contentStackView: UIStackView = {
        let view = UIStackView()
        view.axis = .horizontal
        view.alignment = .center
        view.spacing = 0
        view.isUserInteractionEnabled = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let textLabel: UILabel = {
        let view = UILabel()
        view.numberOfLines = 1
        view.textAlignment = .center
        return view
    }()

    private let iconImageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // MARK: - Init

    public init(
        variant: MDSTextButtonVariant = .default,
        size: MDSTextButtonSize = .medium,
        title: String,
        icon: MDSIcon? = nil
    ) {
        self.variant = variant
        self.size = size
        self.title = title
        self.icon = icon
        super.init(frame: .zero)
        setup()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    // MARK: - Setup
    
    private func setup() {
        setupHierarchy()
        setupLayout()
        updateAppearance()
    }
    
    private func setupHierarchy() {
        addSubview(contentStackView)
        contentStackView.addArrangedSubview(textLabel)
        contentStackView.addArrangedSubview(iconImageView)
    }
    
    private func setupLayout() {
        textLabel.setContentHuggingPriority(.required, for: .horizontal)

        NSLayoutConstraint.activate([
            contentStackView.topAnchor.constraint(equalTo: topAnchor),
            contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            contentStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentStackView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor),
            contentStackView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor),

            iconImageView.widthAnchor.constraint(equalToConstant: size.iconSize),
            iconImageView.heightAnchor.constraint(equalToConstant: size.iconSize),
        ])

        [
            contentStackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            contentStackView.trailingAnchor.constraint(equalTo: trailingAnchor),
        ].forEach {
            $0.priority = .defaultHigh
            $0.isActive = true
        }
    }
    
    // MARK: - Appearance
    
    private func updateAppearance() {
        backgroundColor = .clear
        
        let foreground = color.foreground
        
        textLabel.text = title
        textLabel.setTypography(size.typography, textColor: foreground)

        iconImageView.setIcon(icon, tintColor: foreground)
    }
}
