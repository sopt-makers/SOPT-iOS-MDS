//
//  MDSCheckbox.swift
//  MDS
//
//  Created by 최주리 on 6/6/26.
//

import UIKit

public final class MDSCheckbox: UIControl {
    
    public typealias Size = MDSCheckboxSize

    // MARK: - Properties

    public override var isSelected: Bool {
        didSet { updateAppearance() }
    }

    public override var isEnabled: Bool {
        didSet { updateAppearance() }
    }
    
    public var title: String? {
        didSet { setTitle(title: title) }
    }

    private let size: Size

    // MARK: - UI Components

    private let contentStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.isUserInteractionEnabled = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    /// 박스보다 한 단계 큰 바깥 영역. 레이아웃 크기와 터치 영역을 맡고, 박스는 이 안에서 가운데에 놓인다.
    private let boxContainerView: UIView = {
        let view = UIView()
        view.isUserInteractionEnabled = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let boxView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = BaseRadius.Base.r4
        view.layer.borderWidth = 1
        view.isUserInteractionEnabled = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let checkImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = MDSIcon.checkOutlined.image.withRenderingMode(.alwaysTemplate)
        imageView.isUserInteractionEnabled = false
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.isUserInteractionEnabled = false
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Init

    public init(size: Size = .large, title: String? = nil) {
        self.size = size
        
        super.init(frame: .zero)
        
        setup()
        setTitle(title: title)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError() }

    // MARK: - Setup

    private func setup() {
        setupHierarchy()
        setupLayout()
        setupAction()
        updateAppearance()
    }

    private func setupHierarchy() {
        addSubview(contentStackView)
        contentStackView.addArrangedSubview(boxContainerView)
        contentStackView.addArrangedSubview(titleLabel)
        boxContainerView.addSubview(boxView)
        boxView.addSubview(checkImageView)
    }

    private func setupLayout() {
        contentStackView.spacing = size.padding

        NSLayoutConstraint.activate([
            contentStackView.topAnchor.constraint(equalTo: topAnchor),
            contentStackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            contentStackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            contentStackView.trailingAnchor.constraint(equalTo: trailingAnchor),

            boxContainerView.widthAnchor.constraint(equalToConstant: size.containerSize),
            boxContainerView.heightAnchor.constraint(equalToConstant: size.containerSize),

            boxView.centerXAnchor.constraint(equalTo: boxContainerView.centerXAnchor),
            boxView.centerYAnchor.constraint(equalTo: boxContainerView.centerYAnchor),
            boxView.widthAnchor.constraint(equalToConstant: size.boxSize),
            boxView.heightAnchor.constraint(equalToConstant: size.boxSize),

            checkImageView.centerXAnchor.constraint(equalTo: boxView.centerXAnchor),
            checkImageView.centerYAnchor.constraint(equalTo: boxView.centerYAnchor),
            checkImageView.widthAnchor.constraint(equalToConstant: size.iconSize),
            checkImageView.heightAnchor.constraint(equalToConstant: size.iconSize),
        ])
    }
    
    private func setTitle(title: String?) {
        if let title {
            self.titleLabel.isHidden = false
            self.titleLabel.text = title
            self.titleLabel.setTypography(size.font)
        } else {
            self.titleLabel.isHidden = true
        }
    }

    private func setupAction() {
        addTarget(self, action: #selector(handleTap), for: .touchUpInside)
    }

    @objc private func handleTap() {
        isSelected.toggle()
        sendActions(for: .valueChanged)
    }

    // MARK: - Appearance

    private func updateAppearance() {
        let colorToken = MDSCheckboxColor<UIColor>(isEnabled: isEnabled, isSelected: isSelected)
        
        boxView.backgroundColor = colorToken.backgroundColor
        boxView.layer.borderColor = colorToken.borderColor.cgColor
        checkImageView.tintColor = colorToken.iconColor
        checkImageView.isHidden = !isSelected

        titleLabel.setTypography(size.font, textColor: colorToken.textColor)
    }
}
