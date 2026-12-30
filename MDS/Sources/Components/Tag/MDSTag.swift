//
//  MDSTag.swift
//  MDS
//
//  Created by yungu0010 on 5/18/26.
//

import UIKit

public final class MDSTag: UIView {

    // MARK: - Properties

    public var text: String {
        didSet { updateLabel() }
    }
    
    public var variant: Variant {
        didSet { updateAppearance() }
    }

    public var style: Style {
        didSet { updateAppearance() }
    }
    
    public var icon: MDSIcon? {
        didSet { updateAppearance() }
    }

    private let size: Size
    private let shape: Shape

    private var colorToken: MDSTagColorToken<UIColor> {
        MDSTagColorToken(variant: variant, style: style)
    }

    // MARK: - Private Views

    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.isLayoutMarginsRelativeArrangement = true
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let label: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 1
        return label
    }()

    // MARK: - Init

    public init(
        text: String = "",
        size: Size = .medium,
        shape: Shape = .pill,
        variant: Variant = .default,
        style: Style = .solid,
        icon: MDSIcon? = nil
    ) {
        self.text = text
        self.variant = variant
        self.style = style
        self.icon = icon
        self.size = size
        self.shape = shape
        super.init(frame: .zero)
        
        setupViews()
        updateAppearance()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupViews() {
        addSubview(stackView)
        stackView.addArrangedSubview(iconImageView)
        stackView.addArrangedSubview(label)

        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: size.height),

            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),

            iconImageView.widthAnchor.constraint(equalToConstant: size.iconSize),
            iconImageView.heightAnchor.constraint(equalToConstant: size.iconSize)
        ])
    }

    // MARK: - Apply

    private func updateAppearance() {
        stackView.layoutMargins = UIEdgeInsets(
            top: size.verticalPadding,
            left: size.horizontalPadding,
            bottom: size.verticalPadding,
            right: size.horizontalPadding
        )
        stackView.spacing = size.iconGap

        layer.cornerRadius = shape == .pill ? size.height / 2 : BaseRadius.Base.r4
        layer.masksToBounds = true

        backgroundColor = colorToken.background
        updateLabel()

        iconImageView.setIcon(icon, tintColor: colorToken.foreground)
    }

    private func updateLabel() {
        label.text = text
        label.setTypography(size.typography, textColor: colorToken.foreground)
    }
}
