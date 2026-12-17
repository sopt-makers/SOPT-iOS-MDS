//
//  MDSAvatar.swift
//  MDS
//

import UIKit

public final class MDSAvatar: UIView {

    // MARK: - Private Views

    private let profileImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let fallbackIconView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    // MARK: - Properties

    public var image: UIImage? {
        didSet { applyImageState() }
    }

    public var hasStroke: Bool {
        didSet { layer.borderWidth = hasStroke ? size.strokeWeight : 0 }
    }

    public var strokeColor: UIColor {
        didSet { layer.borderColor = strokeColor.cgColor }
    }

    private let size: MDSAvatarSize
    private let variant: MDSAvatarVariant

    // MARK: - Init

    /// - Parameter size: 아바타의 지름. `MDSAvatarSize` 참고.
    public init(
        size: MDSAvatarSize,
        variant: MDSAvatarVariant = .ghost,
        image: UIImage? = nil,
        hasStroke: Bool = false,
        strokeColor: UIColor = SemanticColor.Stroke.Secondary.default
    ) {
        self.size = size
        self.variant = variant
        self.image = image
        self.hasStroke = hasStroke
        self.strokeColor = strokeColor
        super.init(frame: .zero)
        setupUI()
        setupLayout()
        applyImageState()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError() }

    // MARK: - Layout

    public override var intrinsicContentSize: CGSize {
        CGSize(width: size.rawValue, height: size.rawValue)
    }

    // MARK: - Setup

    private func setupUI() {
        layer.cornerRadius = size.rawValue / 2
        layer.borderWidth = hasStroke ? size.strokeWeight : 0
        layer.borderColor = strokeColor.cgColor
        layer.masksToBounds = true

        backgroundColor = variantBackgroundColor

        fallbackIconView.image = MDSIcon.userFilled.image.withRenderingMode(.alwaysTemplate)
        fallbackIconView.tintColor = variantIconTintColor
    }

    private func setupLayout() {
        // 이미지 크기와 상관없이 `size`로 크기를 고정한다. 넘치는 이미지는 잘린다.
        // 프레임 기반 레이아웃(autoresizing)과 충돌하지 않도록 autoresizing mask 제약은 끈다.
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            widthAnchor.constraint(equalToConstant: size.rawValue),
            heightAnchor.constraint(equalToConstant: size.rawValue)
        ])

        addSubview(profileImageView)
        NSLayoutConstraint.activate([
            profileImageView.topAnchor.constraint(equalTo: topAnchor),
            profileImageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            profileImageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            profileImageView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        addSubview(fallbackIconView)
        NSLayoutConstraint.activate([
            fallbackIconView.centerXAnchor.constraint(equalTo: centerXAnchor),
            fallbackIconView.centerYAnchor.constraint(equalTo: centerYAnchor),
            fallbackIconView.widthAnchor.constraint(equalToConstant: size.rawValue / 2),
            fallbackIconView.heightAnchor.constraint(equalToConstant: size.rawValue / 2)
        ])
    }

    // MARK: - Apply

    private func applyImageState() {
        let hasImage = image != nil
        profileImageView.image = image
        profileImageView.isHidden = !hasImage
        fallbackIconView.isHidden = hasImage
    }

    // MARK: - Variant Appearance

    private var variantBackgroundColor: UIColor {
        switch variant {
        case .ghost: return SemanticColor.Bg.Neutral.ghost
        case .subtle: return SemanticColor.Bg.Neutral.subtle
        }
    }

    private var variantIconTintColor: UIColor {
        switch variant {
        case .ghost, .subtle: return SemanticColor.Fg.Neutral.ghost
        }
    }
}
