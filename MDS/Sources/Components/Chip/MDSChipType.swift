//
//  MDSChipType.swift
//  MDS
//

import UIKit
import SwiftUI

// MDSChip 호환용
public extension MDSChip {
    typealias ChipType = MDSChipVariant
    typealias Size = MDSChipSize
}

public enum MDSChipVariant {
    case outlined
    case solid
}

public enum MDSChipSize {
    case small
    case medium

    var verticalPadding: CGFloat {
        switch self {
        case .small:  return 9
        case .medium: return BaseSpacing.Base.s10
        }
    }

    var horizontalPadding: CGFloat {
        switch self {
        case .small:  return BaseSpacing.Base.s14
        case .medium: return BaseSpacing.Base.s20
        }
    }

    var iconGap: CGFloat {
        BaseSpacing.Base.s4
    }

    var iconSize: CGFloat {
        switch self {
        case .small:  return 16
        case .medium: return 20
        }
    }

    var typography: MDSFont {
        switch self {
        case .small:  return Typography.label3
        case .medium: return Typography.label2
        }
    }
}

// MARK: - Color Token

struct MDSChipColorToken<C> {
    let background: C
    let foreground: C
    let stroke: C?
}

extension MDSChipColorToken where C == UIColor {
    init(variant: MDSChipVariant, isSelected: Bool, isEnabled: Bool) {
        guard isEnabled else {
            background = SemanticColor.Bg.Neutral.ghost
            foreground = SemanticColor.Fg.Neutral.ghost
            stroke = variant == .outlined ? SemanticColor.Stroke.Neutral.Default.disabled : nil
            return
        }

        switch variant {
        case .outlined:
            background = isSelected ? SemanticColor.Bg.Neutral.subtle : SemanticColor.Bg.Neutral.ghost
            foreground = isSelected ? SemanticColor.Fg.Neutral.bold : SemanticColor.Fg.Neutral.default
            stroke = isSelected ? SemanticColor.Stroke.Neutral.inverse : SemanticColor.Stroke.Neutral.subtle
        case .solid:
            background = isSelected ? SemanticColor.Bg.Neutral.inverse : SemanticColor.Bg.Neutral.ghost
            foreground = isSelected ? SemanticColor.Fg.Neutral.inverse : SemanticColor.Fg.Neutral.default
            stroke = nil
        }
    }
}

extension MDSChipColorToken where C == Color {
    init(variant: MDSChipVariant, isSelected: Bool, isEnabled: Bool) {
        guard isEnabled else {
            background = MDSSemanticColor.Bg.Neutral.ghost
            foreground = MDSSemanticColor.Fg.Neutral.ghost
            stroke = variant == .outlined ? MDSSemanticColor.Stroke.Neutral.Default.disabled : nil
            return
        }

        switch variant {
        case .outlined:
            background = isSelected ? MDSSemanticColor.Bg.Neutral.subtle : MDSSemanticColor.Bg.Neutral.ghost
            foreground = isSelected ? MDSSemanticColor.Fg.Neutral.bold : MDSSemanticColor.Fg.Neutral.default
            stroke = isSelected ? MDSSemanticColor.Stroke.Neutral.inverse : MDSSemanticColor.Stroke.Neutral.subtle
        case .solid:
            background = isSelected ? MDSSemanticColor.Bg.Neutral.inverse : MDSSemanticColor.Bg.Neutral.ghost
            foreground = isSelected ? MDSSemanticColor.Fg.Neutral.inverse : MDSSemanticColor.Fg.Neutral.default
            stroke = nil
        }
    }
}
