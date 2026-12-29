//
//  MDSReactionButton.swift
//  MDS
//
//  Created by 최주리 on 6/4/26.
//

import UIKit

public final class MDSReactionButton: UIControl {
    
    // MARK: - Properties
    
    public var count: Int? {
        didSet {
            updateAppearance()
        }
    }
    
    public override var isSelected: Bool {
        didSet { updateAppearance() }
    }
    
    public override var isEnabled: Bool {
        didSet { updateAppearance() }
    }
    
    private var color: MDSReactionButtonColor<UIColor> {
        .init(isSelected: isSelected, isEnabled: isEnabled)
    }
    
    private let size: MDSReactionButtonSize
    private let title: String
    private let icon: MDSIcon?
    private let iconTint: MDSIcon.Tint
    private let trailingIcon: MDSIcon?
    private let trailingIconTint: MDSIcon.Tint
    
    // MARK: - Subviews
    
    private let contentStackView: UIStackView = {
        let view = UIStackView()
        view.axis = .horizontal
        view.alignment = .center
        view.isUserInteractionEnabled = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let leadingImageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private let titleLabel: UILabel = {
        let view = UILabel()
        view.numberOfLines = 1
        view.textAlignment = .center
        return view
    }()
    
    private let countLabel: UILabel = {
        let view = UILabel()
        view.numberOfLines = 1
        view.textAlignment = .center
        return view
    }()
    
    private let trailingImageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    // MARK: - Init
    
    public init(
        size: MDSReactionButtonSize = .medium,
        icon: MDSIcon? = nil,
        iconTint: MDSIcon.Tint = .automatic,
        trailingIcon: MDSIcon? = nil,
        trailingIconTint: MDSIcon.Tint = .automatic,
        title: String,
        count: Int? = nil,
        isSelected: Bool = false
    ) {
        self.size = size
        self.icon = icon
        self.iconTint = iconTint
        self.trailingIcon = trailingIcon
        self.trailingIconTint = trailingIconTint
        self.title = title
        self.count = count
        
        super.init(frame: .zero)
        
        self.isSelected = isSelected
        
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
        contentStackView.addArrangedSubview(leadingImageView)
        contentStackView.addArrangedSubview(titleLabel)
        contentStackView.addArrangedSubview(countLabel)
        contentStackView.addArrangedSubview(trailingImageView)
    }
    
    private func setupLayout() {
        titleLabel.setContentHuggingPriority(.required, for: .horizontal)
        titleLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        countLabel.setContentHuggingPriority(.required, for: .horizontal)
        countLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        NSLayoutConstraint.activate([
            contentStackView.topAnchor.constraint(equalTo: topAnchor, constant: size.verticalPadding),
            contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -size.verticalPadding),
            contentStackView.centerXAnchor.constraint(equalTo: centerXAnchor),

            leadingImageView.widthAnchor.constraint(equalToConstant: size.iconSize),
            leadingImageView.heightAnchor.constraint(equalToConstant: size.iconSize),
            trailingImageView.widthAnchor.constraint(equalToConstant: size.iconSize),
            trailingImageView.heightAnchor.constraint(equalToConstant: size.iconSize),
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
        contentStackView.spacing = size.itemGap
        
        leadingImageView.setIcon(icon, tint: iconTint, tintColor: color.foreground)
        trailingImageView.setIcon(trailingIcon, tint: trailingIconTint, tintColor: color.foreground)

        titleLabel.text = title
        titleLabel.setTypography(size.typography, textColor: color.foreground)

        if let count {
            countLabel.isHidden = false
            countLabel.text = "\(count)"
            countLabel.setTypography(size.typography, textColor: color.foreground)
            accessibilityLabel = "\(title) \(count)"
        } else {
            countLabel.isHidden = true
            accessibilityLabel = title
        }
        
        if size != .xsmall {
            layer.cornerRadius = size.height / 2
            layer.masksToBounds = true
            layer.borderWidth = 1
            layer.borderColor = color.stroke.cgColor
            backgroundColor = color.background
        } else {
            layer.borderWidth = 0
            backgroundColor = .clear
        }
    }
}
