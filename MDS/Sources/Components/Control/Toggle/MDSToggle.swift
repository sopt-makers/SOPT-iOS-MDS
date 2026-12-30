//
//  MDSToggle.swift
//  MDS
//
//  Created by 최주리 on 6/14/26.
//

import UIKit

public final class MDSToggle: UIControl {

    // MARK: - Properties

    public var isOn: Bool = false {
        didSet {
            updateThumbPosition(animated: true)
            updateColors()
        }
    }

    public override var isEnabled: Bool {
        didSet {
            updateColors()
        }
    }

    private let toggleSize: Size
    private var thumbLeadingConstraint: NSLayoutConstraint?

    private var colorToken: MDSToggleColorToken<UIColor> {
        MDSToggleColorToken(isEnabled: isEnabled, isOn: isOn)
    }

    // MARK: - UI Components

    private let trackView: UIView = {
        let view = UIView()
        view.isUserInteractionEnabled = false
        return view
    }()

    private let thumbView: UIView = {
        let view = UIView()
        view.isUserInteractionEnabled = false
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        view.layer.shadowRadius = BaseRadius.Base.r2
        return view
    }()

    // MARK: - Init

    public init(size: Size = .large) {
        self.toggleSize = size
        super.init(frame: .zero)
        setup()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError() }

    // MARK: - Setup

    private func setup() {
        setupHierarchy()
        setupLayout()
        setupAction()
        updateThumbPosition(animated: true)
        updateColors()
    }

    private func setupHierarchy() {
        addSubview(trackView)
        trackView.addSubview(thumbView)
    }

    private func setupLayout() {
        trackView.translatesAutoresizingMaskIntoConstraints = false
        thumbView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            trackView.topAnchor.constraint(equalTo: topAnchor),
            trackView.bottomAnchor.constraint(equalTo: bottomAnchor),
            trackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            trackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            trackView.widthAnchor.constraint(equalToConstant: toggleSize.width),
            trackView.heightAnchor.constraint(equalToConstant: toggleSize.height),

            thumbView.centerYAnchor.constraint(equalTo: trackView.centerYAnchor),
            thumbView.widthAnchor.constraint(equalToConstant: toggleSize.thumbSize),
            thumbView.heightAnchor.constraint(equalToConstant: toggleSize.thumbSize)
        ])
        
        thumbLeadingConstraint = thumbView.leadingAnchor.constraint(equalTo: trackView.leadingAnchor, constant: toggleSize.thumbPadding)
        thumbLeadingConstraint?.isActive = true

        trackView.layer.cornerRadius = toggleSize.height / 2
        thumbView.layer.cornerRadius = toggleSize.thumbSize / 2
    }

    private func setupAction() {
        addTarget(self, action: #selector(handleTap), for: .touchUpInside)
    }

    @objc private func handleTap() {
        isOn.toggle()
    }

    // MARK: - Appearance
    
    private func updateColors() {
        trackView.backgroundColor = colorToken.track
        thumbView.backgroundColor = colorToken.thumb
    }
    
    private func updateThumbPosition(animated: Bool) {
        let constant = isOn ? (toggleSize.width - toggleSize.thumbSize - toggleSize.thumbPadding) : toggleSize.thumbPadding

        guard animated, window != nil else {
            thumbLeadingConstraint?.constant = constant
            return
        }

        UIView.animate(withDuration: 0.2) { [weak self] in
            self?.thumbLeadingConstraint?.constant = constant
            self?.trackView.layoutIfNeeded()
        }
    }
}
