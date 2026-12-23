//
//  MDSRadioButton.swift
//  MDS
//

import UIKit

public final class MDSRadioButton: UIControl {

    // MARK: - Properties

    public override var isSelected: Bool {
        didSet { updateCircle(colorToken: MDSRadioButtonColor<UIColor>(isEnabled: isEnabled, isSelected: isSelected)) }
    }

    public override var isEnabled: Bool {
        didSet {
            let colorToken = MDSRadioButtonColor<UIColor>(isEnabled: isEnabled, isSelected: isSelected)
            updateCircle(colorToken: colorToken)
            updateLabel(colorToken: colorToken)
        }
    }

    public var labelText: String? {
        didSet { updateLabel(colorToken: MDSRadioButtonColor<UIColor>(isEnabled: isEnabled, isSelected: isSelected)) }
    }

    private let size: MDSRadioButtonSize

    // MARK: - UI Components

    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .horizontal
        sv.alignment = .center
        sv.isUserInteractionEnabled = false
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let circleView: UIView = {
        let view = UIView()
        view.isUserInteractionEnabled = false
        return view
    }()

    private let dotView: UIView = {
        let view = UIView()
        view.isUserInteractionEnabled = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 1
        label.isUserInteractionEnabled = false
        return label
    }()

    // MARK: - Init

    public init(size: MDSRadioButtonSize = .large, label: String? = nil) {
        self.size = size
        super.init(frame: .zero)
        self.labelText = label
        setup()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError() }

    // MARK: - Setup

    private func setup() {
        setupHierarchy()
        setupLayout()
        addTarget(self, action: #selector(handleTap), for: .touchUpInside)
        let colorToken = MDSRadioButtonColor<UIColor>(isEnabled: isEnabled, isSelected: isSelected)
        updateCircle(colorToken: colorToken)
        updateLabel(colorToken: colorToken)
    }

    private func setupHierarchy() {
        addSubview(stackView)
        stackView.addArrangedSubview(circleView)
        stackView.addArrangedSubview(titleLabel)
        circleView.addSubview(dotView)
    }

    private func setupLayout() {
        stackView.spacing = size.gap

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),

            circleView.widthAnchor.constraint(equalToConstant: size.circleSize),
            circleView.heightAnchor.constraint(equalToConstant: size.circleSize),

            dotView.centerXAnchor.constraint(equalTo: circleView.centerXAnchor),
            dotView.centerYAnchor.constraint(equalTo: circleView.centerYAnchor),
            dotView.widthAnchor.constraint(equalToConstant: size.dotSize),
            dotView.heightAnchor.constraint(equalToConstant: size.dotSize),
        ])

        circleView.layer.cornerRadius = size.circleSize / 2
        dotView.layer.cornerRadius = size.dotSize / 2
    }

    @objc private func handleTap() {
        guard !isSelected else { return }
        isSelected = true
        sendActions(for: .valueChanged)
    }

    // MARK: - Appearance

    private func updateCircle(colorToken: MDSRadioButtonColor<UIColor>) {
        circleView.backgroundColor = colorToken.circleFillColor
        circleView.layer.borderColor = colorToken.circleBorderColor.cgColor
        circleView.layer.borderWidth = colorToken.circleBorderWidth
        dotView.backgroundColor = colorToken.dotColor
        dotView.isHidden = !isSelected
    }

    private func updateLabel(colorToken: MDSRadioButtonColor<UIColor>) {
        guard let text = labelText, !text.isEmpty else {
            titleLabel.isHidden = true
            return
        }
        titleLabel.isHidden = false
        titleLabel.text = text
        titleLabel.setTypography(size.typography, textColor: colorToken.labelColor)
    }
}
