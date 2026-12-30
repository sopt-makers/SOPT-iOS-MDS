//
//  MDSTagType.swift
//  MDS
//
//  Created by yungu0010 on 5/18/26.
//

import UIKit
import SwiftUI

public extension MDSTag {
    typealias Size = MDSTagSize
    typealias Shape = MDSTagShape
    typealias Variant = MDSTagVariant
    typealias Style = MDSTagStyle
}

public enum MDSTagSize {
    case small, medium

    var height: CGFloat {
        switch self {
        case .small:  return 24
        case .medium: return 26
        }
    }

    var verticalPadding: CGFloat {
        BaseSpacing.Base.s4
    }

    var horizontalPadding: CGFloat {
        BaseSpacing.Base.s8
    }

    var iconGap: CGFloat {
        BaseSpacing.Base.s4
    }

    var iconSize: CGFloat {
        switch self {
        case .small:  return 12
        case .medium: return 14
        }
    }

    var typography: MDSFont {
        switch self {
        case .small:  return Typography.label4
        case .medium: return Typography.label3
        }
    }
}

public enum MDSTagShape {
    case rect, pill
}

public enum MDSTagVariant {
    case `default`, primary, secondary
}

public enum MDSTagStyle {
    case solid, subtle
}

// MARK: - Color Token

struct MDSTagColorToken<C> {
    let background: C
    let foreground: C
}

extension MDSTagColorToken where C == UIColor {
    init(variant: MDSTagVariant, style: MDSTagStyle) {
        switch (variant, style) {
        case (.default, .solid):
            background = SemanticColor.Bg.Neutral.subtle
            foreground = SemanticColor.Fg.Neutral.bold
        case (.default, .subtle):
            background = SemanticColor.Bg.Neutral.subtle
            foreground = SemanticColor.Fg.Neutral.subtle
        case (.primary, .solid):
            background = SemanticColor.Bg.Brand.default
            foreground = SemanticColor.Fg.Neutral.inverse
        case (.primary, .subtle):
            background = SemanticColor.Bg.Brand.ghost
            foreground = SemanticColor.Fg.Brand.default
        case (.secondary, .solid):
            background = SemanticColor.Bg.Secondary.default
            foreground = SemanticColor.Fg.Neutral.bold
        case (.secondary, .subtle):
            background = SemanticColor.Bg.Secondary.subtle
            foreground = SemanticColor.Fg.Secondary.default
        }
    }
}

extension MDSTagColorToken where C == Color {
    init(variant: MDSTagVariant, style: MDSTagStyle) {
        switch (variant, style) {
        case (.default, .solid):
            background = MDSSemanticColor.Bg.Neutral.subtle
            foreground = MDSSemanticColor.Fg.Neutral.bold
        case (.default, .subtle):
            background = MDSSemanticColor.Bg.Neutral.subtle
            foreground = MDSSemanticColor.Fg.Neutral.subtle
        case (.primary, .solid):
            background = MDSSemanticColor.Bg.Brand.default
            foreground = MDSSemanticColor.Fg.Neutral.inverse
        case (.primary, .subtle):
            background = MDSSemanticColor.Bg.Brand.ghost
            foreground = MDSSemanticColor.Fg.Brand.default
        case (.secondary, .solid):
            background = MDSSemanticColor.Bg.Secondary.default
            foreground = MDSSemanticColor.Fg.Neutral.bold
        case (.secondary, .subtle):
            background = MDSSemanticColor.Bg.Secondary.subtle
            foreground = MDSSemanticColor.Fg.Secondary.default
        }
    }
}
