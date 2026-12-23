//
//  MDSAvatar.swift
//  MDS
//

import UIKit

public final class MDSAvatar: UIView {

    // MARK: - Nested Types

    public typealias Variant = MDSAvatarVariant
    public typealias Size = MDSAvatarSize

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
        didSet { layer.borderWidth = hasStroke ? strokeWeight : 0 }
    }

    public var strokeColor: UIColor {
        didSet { layer.borderColor = strokeColor.cgColor }
    }

    // TODO: `init(size: CGFloat, ...)` 제거 시 `diameter`/`strokeWeight`를 `size: Size` 하나로 교체
    private let diameter: CGFloat
    private let strokeWeight: CGFloat
    private let variant: Variant

    // MARK: - Init

    /// - Parameter size: 아바타의 지름. `MDSAvatarSize` 참고.
    public convenience init(
        size: Size,
        variant: Variant = .ghost,
        image: UIImage? = nil,
        hasStroke: Bool = false,
        strokeColor: UIColor = SemanticColor.Stroke.Secondary.default
    ) {
        self.init(
            diameter: size.rawValue,
            strokeWeight: size.strokeWeight,
            variant: variant,
            image: image,
            hasStroke: hasStroke,
            strokeColor: strokeColor
        )
    }

    /// 지름을 직접 입력하는 방식. 기존 동작(stroke 두께 계산 포함)을 그대로 유지
    // TODO: 다음 메이저 버전에서 제거 — 이 init과 아래 `legacyStrokeWeight(for:)`를 함께 제거.
    //       제거 후에는 private designated init을 `MDSAvatarSize`를 받는 init 하나로 합쳐
    //       `diameter`/`strokeWeight` 프로퍼티를 `size: MDSAvatarSize`로 되돌릴 수 있다.
    @available(*, deprecated, message: "MDSAvatarSize를 사용하세요. 다음 메이저 버전에서 제거됩니다.")
    public convenience init(
        size: CGFloat,
        variant: Variant = .ghost,
        image: UIImage? = nil,
        hasStroke: Bool = false,
        strokeColor: UIColor = SemanticColor.Stroke.Secondary.default
    ) {
        self.init(
            diameter: size,
            strokeWeight: Self.legacyStrokeWeight(for: size),
            variant: variant,
            image: image,
            hasStroke: hasStroke,
            strokeColor: strokeColor
        )
    }

    // TODO: `init(size: CGFloat, ...)` 제거 시 `init(size: Size, ...)`와 합치기
    private init(
        diameter: CGFloat,
        strokeWeight: CGFloat,
        variant: Variant,
        image: UIImage?,
        hasStroke: Bool,
        strokeColor: UIColor
    ) {
        self.diameter = diameter
        self.strokeWeight = strokeWeight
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
        CGSize(width: diameter, height: diameter)
    }

    // MARK: - Setup

    private func setupUI() {
        layer.cornerRadius = diameter / 2
        layer.borderWidth = hasStroke ? strokeWeight : 0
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
            widthAnchor.constraint(equalToConstant: diameter),
            heightAnchor.constraint(equalToConstant: diameter)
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
            fallbackIconView.widthAnchor.constraint(equalToConstant: diameter / 2),
            fallbackIconView.heightAnchor.constraint(equalToConstant: diameter / 2)
        ])
    }

    // MARK: - Apply

    private func applyImageState() {
        let hasImage = image != nil
        profileImageView.image = image
        profileImageView.isHidden = !hasImage
        fallbackIconView.isHidden = hasImage
    }

    // TODO: `init(size: CGFloat, ...)` 제거 시 함께 삭제
    private static func legacyStrokeWeight(for size: CGFloat) -> CGFloat {
        if size < 40 { return 1 }
        if size < 64 { return 2 }
        if size < 160 { return 3 }
        if size < 180 { return 4 }
        return 4 * (size / 180)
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
