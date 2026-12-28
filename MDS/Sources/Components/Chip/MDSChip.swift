//
//  MDSChip.swift
//  MDS
//

import UIKit

public final class MDSChip: UIControl {

    // MARK: - Properties

    public var chipTitle: String? {
        didSet { updateAppearance() }
    }

    public var prefixIcon: MDSIcon? {
        didSet { updateAppearance() }
    }

    public var suffixIcon: MDSIcon? {
        didSet { updateAppearance() }
    }

    public override var isSelected: Bool {
        didSet { updateAppearance() }
    }

    public override var isEnabled: Bool {
        didSet { updateAppearance() }
    }

    private let chipSize: MDSChipSize
    private let chipType: MDSChipVariant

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
        view.numberOfLines = 1
        view.textAlignment = .center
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
        size: MDSChipSize = .medium,
        type: MDSChipVariant = .outlined,
        prefixIcon: MDSIcon? = nil,
        suffixIcon: MDSIcon? = nil
    ) {
        self.chipSize = size
        self.chipType = type
        self.prefixIcon = prefixIcon
        self.suffixIcon = suffixIcon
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
        addSubview(contentStackView)
        contentStackView.addArrangedSubview(prefixImageView)
        contentStackView.addArrangedSubview(titleLabel)
        contentStackView.addArrangedSubview(suffixImageView)
    }

    private func setupLayout() {
        let vertical = chipSize.verticalPadding
        let horizontal = chipSize.horizontalPadding
        let iconSize = chipSize.iconSize
        contentStackView.spacing = chipSize.iconGap

        titleLabel.setContentHuggingPriority(.required, for: .horizontal)

        NSLayoutConstraint.activate([
            contentStackView.topAnchor.constraint(equalTo: topAnchor, constant: vertical),
            contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -vertical),
            contentStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentStackView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: horizontal),
            contentStackView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -horizontal),

            prefixImageView.widthAnchor.constraint(equalToConstant: iconSize),
            prefixImageView.heightAnchor.constraint(equalToConstant: iconSize),
            suffixImageView.widthAnchor.constraint(equalToConstant: iconSize),
            suffixImageView.heightAnchor.constraint(equalToConstant: iconSize),
        ])

        [
            contentStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: horizontal),
            contentStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -horizontal),
        ].forEach {
            $0.priority = .defaultHigh
            $0.isActive = true
        }
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = bounds.height / 2
    }

    // MARK: - Appearance

    private func updateAppearance() {
        let colorToken = MDSChipColorToken<UIColor>(variant: chipType, isSelected: isSelected, isEnabled: isEnabled)

        layer.masksToBounds = true
        layer.borderWidth = colorToken.stroke == nil ? 0 : 1
        layer.borderColor = colorToken.stroke?.cgColor
        backgroundColor = colorToken.background

        titleLabel.text = chipTitle ?? ""
        titleLabel.setTypography(chipSize.typography, textColor: colorToken.foreground)

        prefixImageView.setIcon(prefixIcon, tintColor: colorToken.foreground)
        suffixImageView.setIcon(suffixIcon, tintColor: colorToken.foreground)
    }
}
