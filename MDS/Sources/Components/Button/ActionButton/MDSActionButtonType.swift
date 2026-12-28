//
//  MDSActionButtonType.swift
//  MDS
//
//  Created by yungu0010 on 5/25/26.
//

import UIKit
import SwiftUI

public extension MDSActionButton {
    typealias Variant = MDSActionButtonVariant
    typealias Size = MDSActionButtonSize
}

public enum MDSActionButtonVariant {
    case primary
    case secondary
    case danger
}

public enum MDSActionButtonSize {
    case xsmall
    case small
    case medium
    case large
}

extension MDSActionButtonSize {
    var height: CGFloat {
        switch self {
        case .xsmall: 32
        case .small: 38
        case .medium: 46
        case .large: 56
        }
    }
    
    var cornerRadius: CGFloat {
        switch self {
        case .xsmall: BaseRadius.Base.r16
        case .small: BaseRadius.Base.r8
        case .medium: BaseRadius.Base.r10
        case .large: BaseRadius.Base.r12
        }
    }
    
    var verticalPadding: CGFloat {
        switch self {
        case .xsmall: BaseSpacing.Base.s8
        case .small: BaseSpacing.Base.s10
        case .medium: BaseSpacing.Base.s12
        case .large: BaseSpacing.Base.s14
        }
    }
    
    var horizontalPadding: CGFloat {
        switch self {
        case .xsmall, .small: BaseSpacing.Base.s12
        case .medium: BaseSpacing.Base.s16
        case .large: BaseSpacing.Base.s20
        }
    }
    
    var iconSize: CGFloat {
        switch self {
        case .xsmall, .small: 16
        case .medium: 20
        case .large: 24
        }
    }
    
    var iconGap: CGFloat {
        switch self {
        case .xsmall: BaseSpacing.Base.s2
        default: BaseSpacing.Base.s4
        }
    }
    
    var typography: MDSFont {
        switch self {
        case .xsmall: Typography.label4
        case .small: Typography.label3
        case .medium: Typography.label2
        case .large: Typography.label1
        }
    }
}
struct MDSActionButtonColor<C> {
    let background: C
    let foreground: C
}

extension MDSActionButtonColor where C == UIColor {
    init(variant: MDSActionButtonVariant, isHighlighted: Bool, isEnabled: Bool) {
        guard isEnabled else {
            background = SemanticColor.Bg.Neutral.Default.disabled
            foreground = SemanticColor.Fg.Neutral.Default.disabled
            return
        }
        switch variant {
        case .primary:
            background = isHighlighted
                ? SemanticColor.Bg.Neutral.Inverse.pressed
                : SemanticColor.Bg.Neutral.inverse
            foreground = SemanticColor.Fg.Neutral.inverse
        case .secondary:
            background = isHighlighted
                ? SemanticColor.Bg.Neutral.Subtle.pressed
                : SemanticColor.Bg.Neutral.subtle
            foreground = SemanticColor.Fg.Neutral.bold
        case .danger:
            background = isHighlighted
                ? SemanticColor.Bg.Danger.Default.pressed
                : SemanticColor.Bg.Danger.default
            foreground = SemanticColor.Fg.Neutral.bold
        }
    }
}

extension MDSActionButtonColor where C == Color {
    init(variant: MDSActionButtonVariant, isHighlighted: Bool, isEnabled: Bool) {
        guard isEnabled else {
            background = MDSSemanticColor.Bg.Neutral.Default.disabled
            foreground = MDSSemanticColor.Fg.Neutral.Default.disabled
            return
        }
        switch variant {
        case .primary:
            background = isHighlighted
                ? MDSSemanticColor.Bg.Neutral.Inverse.pressed
                : MDSSemanticColor.Bg.Neutral.inverse
            foreground = MDSSemanticColor.Fg.Neutral.inverse
        case .secondary:
            background = isHighlighted
                ? MDSSemanticColor.Bg.Neutral.Subtle.pressed
                : MDSSemanticColor.Bg.Neutral.subtle
            foreground = MDSSemanticColor.Fg.Neutral.bold
        case .danger:
            background = isHighlighted
                ? MDSSemanticColor.Bg.Danger.Default.pressed
                : MDSSemanticColor.Bg.Danger.default
            foreground = MDSSemanticColor.Fg.Neutral.bold
        }
    }
}
