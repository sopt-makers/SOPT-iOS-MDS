//
//  MDSFloatingButtonType.swift
//  MDS
//
//  Created by yungu0010 on 5/31/26.
//

import UIKit
import SwiftUI

public extension MDSFloatingButton {
    typealias Size = MDSFloatingButtonSize
}

public enum MDSFloatingButtonSize {
    case `default`
    case extended
}

extension MDSFloatingButtonSize {
    var height: CGFloat { 48 }
    
    var cornerRadius: CGFloat { BaseRadius.Base.r16 }
    
    var verticalPadding: CGFloat {
        switch self {
        case .default: BaseSpacing.Base.s10
        case .extended: BaseSpacing.Base.s12
        }
    }
    
    var horizontalPadding: CGFloat {
        switch self {
        case .default: BaseSpacing.Base.s10
        case .extended: BaseSpacing.Base.s14
        }
    }
    
    var iconSize: CGFloat {
        switch self {
        case .default: 28
        case .extended: 24
        }
    }
    
    var iconGap: CGFloat {
        switch self {
        case .default: BaseSpacing.Base.s0
        case .extended: BaseSpacing.Base.s4
        }
    }
    
    var typography: MDSFont { Typography.label1 }
}

struct MDSFloatingButtonColor<C> {
    let background: C
    let foreground: C
}

extension MDSFloatingButtonColor where C == UIColor {
    init(isHighlighted: Bool, isEnabled: Bool) {
        guard isEnabled else {
            background = SemanticColor.Bg.Neutral.Default.disabled
            foreground = SemanticColor.Fg.Neutral.Default.disabled
            return
        }
        background = isHighlighted
            ? SemanticColor.Bg.Neutral.Inverse.pressed
            : SemanticColor.Bg.Neutral.inverse
        foreground = SemanticColor.Fg.Neutral.inverse
    }
}

extension MDSFloatingButtonColor where C == Color {
    init(isHighlighted: Bool, isEnabled: Bool) {
        guard isEnabled else {
            background = MDSSemanticColor.Bg.Neutral.Default.disabled
            foreground = MDSSemanticColor.Fg.Neutral.Default.disabled
            return
        }
        background = isHighlighted
            ? MDSSemanticColor.Bg.Neutral.Inverse.pressed
            : MDSSemanticColor.Bg.Neutral.inverse
        foreground = MDSSemanticColor.Fg.Neutral.inverse
    }
}
