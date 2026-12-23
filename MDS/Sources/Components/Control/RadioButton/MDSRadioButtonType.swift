//
//  MDSRadioButtonType.swift
//  MDS
//

import UIKit
import SwiftUI

// MDSRadioButton 호환용
public extension MDSRadioButton {
    typealias Size = MDSRadioButtonSize
}

public enum MDSRadioButtonSize {
    case small
    case large
}

// MARK: - SizeToken

extension MDSRadioButtonSize {
    var circleSize: CGFloat {
        switch self {
        case .small: 16
        case .large: 22
        }
    }
    
    var dotSize: CGFloat {
        switch self {
        case .small: 8
        case .large: 10
        }
    }
    
    var gap: CGFloat {
        switch self {
        case .small: 7
        case .large: BaseSpacing.Base.s10
        }
    }
    
    var typography: MDSFont {
        switch self {
        case .small: Typography.label3
        case .large: Typography.label2
        }
    }
}

// MARK: - ColorToken

public struct MDSRadioButtonColor<C> {
    let circleFillColor: C
    let circleBorderColor: C
    let circleBorderWidth: CGFloat
    let dotColor: C
    let labelColor: C
}

extension MDSRadioButtonColor where C == UIColor {
    init(isEnabled: Bool, isSelected: Bool) {
        switch (isEnabled, isSelected) {
        case (true, false):
            circleFillColor = .clear
            circleBorderColor = SemanticColor.Stroke.Neutral.default
            circleBorderWidth = 1
            dotColor = .clear
            labelColor = SemanticColor.Fg.Neutral.bold
        case (true, true):
            circleFillColor = SemanticColor.Fg.Secondary.default
            circleBorderColor = .clear
            circleBorderWidth = 0
            dotColor = SemanticColor.Fg.Neutral.bold
            labelColor = SemanticColor.Fg.Neutral.bold
        case (false, false):
            circleFillColor = .clear
            circleBorderColor = SemanticColor.Stroke.Neutral.Default.disabled
            circleBorderWidth = 1
            dotColor = .clear
            labelColor = SemanticColor.Fg.Neutral.Default.disabled
        case (false, true):
            circleFillColor = SemanticColor.Fg.Neutral.Ghost.disabled
            circleBorderColor = .clear
            circleBorderWidth = 0
            dotColor = SemanticColor.Fg.Neutral.ghost
            labelColor = SemanticColor.Fg.Neutral.Default.disabled
        }
    }
}

extension MDSRadioButtonColor where C == Color {
    init(isEnabled: Bool, isSelected: Bool) {
        switch (isEnabled, isSelected) {
        case (true, false):
            circleFillColor = .clear
            circleBorderColor = MDSSemanticColor.Stroke.Neutral.default
            circleBorderWidth = 1
            dotColor = .clear
            labelColor = MDSSemanticColor.Fg.Neutral.bold
        case (true, true):
            circleFillColor = MDSSemanticColor.Fg.Secondary.default
            circleBorderColor = .clear
            circleBorderWidth = 0
            dotColor = MDSSemanticColor.Fg.Neutral.bold
            labelColor = MDSSemanticColor.Fg.Neutral.bold
        case (false, false):
            circleFillColor = .clear
            circleBorderColor = MDSSemanticColor.Stroke.Neutral.Default.disabled
            circleBorderWidth = 1
            dotColor = .clear
            labelColor = MDSSemanticColor.Fg.Neutral.Default.disabled
        case (false, true):
            circleFillColor = MDSSemanticColor.Fg.Neutral.Ghost.disabled
            circleBorderColor = .clear
            circleBorderWidth = 0
            dotColor = MDSSemanticColor.Fg.Neutral.ghost
            labelColor = MDSSemanticColor.Fg.Neutral.Default.disabled
        }
    }

}
