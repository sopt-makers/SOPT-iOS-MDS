//
//  MDSReactionButtonType.swift
//  MDS
//
//  Created by 최주리 on 6/4/26.
//

import SwiftUI
import UIKit

public extension MDSReactionButton {
    typealias Size = MDSReactionButtonSize
}

public enum MDSReactionButtonSize {
    case xsmall
    case small
    case medium
    case large
}

extension MDSReactionButtonSize {
    var height: CGFloat {
        switch self {
        case .xsmall: 20
        case .small: 32
        case .medium: 38
        case .large: 54
        }
    }
    
    var horizontalPadding: CGFloat {
        switch self {
        case .xsmall: BaseSpacing.Base.s4
        case .small: BaseSpacing.Base.s14
        case .medium: BaseSpacing.Base.s16
        case .large: BaseSpacing.Base.s24
        }
    }
    
    var verticalPadding: CGFloat {
        switch self {
        case .xsmall: BaseSpacing.Base.s2
        case .small: BaseSpacing.Base.s8
        case .medium: BaseSpacing.Base.s10
        case .large: BaseSpacing.Base.s14
        }
    }
    
    var iconSize: CGFloat {
        switch self {
        case .xsmall, .small, .medium: 16
        case .large: 24
        }
    }
    
    var itemGap: CGFloat {
        switch self {
        case .xsmall, .small, .medium: BaseSpacing.Base.s4
        case .large: BaseSpacing.Base.s6
        }
    }
    
    var typography: MDSFont {
        switch self {
        case .xsmall, .small: Typography.label4
        case .medium: Typography.label3
        case .large: Typography.label1
        }
    }
}


struct MDSReactionButtonColor<C> {
    let background: C
    let foreground: C
    let stroke: C
}

extension MDSReactionButtonColor where C == UIColor {
    init(isSelected: Bool, isEnabled: Bool) {
        guard isEnabled else {
            background = SemanticColor.Bg.Neutral.Default.disabled
            foreground = SemanticColor.Fg.Neutral.Default.disabled
            stroke = SemanticColor.Stroke.Neutral.Default.disabled
            return
        }
        
        if isSelected {
            background = .clear
            foreground = SemanticColor.Fg.Neutral.bold
            stroke = SemanticColor.Stroke.Neutral.default
        } else {
            background = .clear
            foreground = SemanticColor.Fg.Neutral.default
            stroke = SemanticColor.Stroke.Neutral.default
        }
    }
}

extension MDSReactionButtonColor where C == Color {
    init(isSelected: Bool, isEnabled: Bool) {
        guard isEnabled else {
            background = MDSSemanticColor.Bg.Neutral.Default.disabled
            foreground = MDSSemanticColor.Fg.Neutral.Default.disabled
            stroke = MDSSemanticColor.Stroke.Neutral.Default.disabled
            return
        }
        
        if isSelected {
            background = .clear
            foreground = MDSSemanticColor.Fg.Neutral.bold
            stroke = MDSSemanticColor.Stroke.Neutral.default
        } else {
            background = .clear
            foreground = MDSSemanticColor.Fg.Neutral.default
            stroke = MDSSemanticColor.Stroke.Neutral.default
        }
    }
}
