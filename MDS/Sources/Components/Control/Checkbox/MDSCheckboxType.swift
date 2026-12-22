//
//  MDSCheckboxType.swift
//  MDS
//
//  Created by 최주리 on 6/6/26.
//

import UIKit
import SwiftUI

public enum MDSCheckboxSize {
    case small
    case large
}

extension MDSCheckboxSize {
    var iconSize: CGFloat {
        switch self {
        case .small: 12
        case .large: 14
        }
    }
    
    var boxSize: CGFloat {
        switch self {
        case .small: 16
        case .large: 20
        }
    }
    
    var containerSize: CGFloat {
        switch self {
        case .small: 20
        case .large: 24
        }
    }
    
    var padding: CGFloat {
        switch self {
        case .small: BaseSpacing.Base.s4
        case .large: BaseSpacing.Base.s8
        }
    }
    
    var font: MDSFont {
        switch self {
        case .small: Typography.label3
        case .large: Typography.label2
        }
    }
}

struct MDSCheckboxColor<C> {
    let backgroundColor: C
    let borderColor: C
    let iconColor: C
    let textColor: C
}

extension MDSCheckboxColor where C == UIColor {
    init(isEnabled: Bool, isSelected: Bool) {
        switch (isEnabled, isSelected) {
        case (true, true):
            backgroundColor = SemanticColor.Fg.Secondary.default
            borderColor = .clear
            iconColor = SemanticColor.Fg.Neutral.bold
            textColor = SemanticColor.Fg.Neutral.bold
        case (true, false):
            backgroundColor = .clear
            borderColor = SemanticColor.Stroke.Neutral.default
            iconColor = .clear
            textColor = SemanticColor.Fg.Neutral.bold
        case (false, true):
            backgroundColor = SemanticColor.Fg.Neutral.Ghost.disabled
            borderColor = .clear
            iconColor = SemanticColor.Fg.Neutral.ghost
            textColor = SemanticColor.Fg.Neutral.Default.disabled
        case (false, false):
            backgroundColor = .clear
            borderColor = SemanticColor.Stroke.Neutral.Default.disabled
            iconColor = .clear
            textColor = SemanticColor.Fg.Neutral.Default.disabled
        }
    }
}

extension MDSCheckboxColor where C == Color {
    init(isEnabled: Bool, isSelected: Bool) {
        switch (isEnabled, isSelected) {
        case (true, true):
            backgroundColor = MDSSemanticColor.Fg.Secondary.default
            borderColor = .clear
            iconColor = MDSSemanticColor.Fg.Neutral.bold
            textColor = MDSSemanticColor.Fg.Neutral.bold
        case (true, false):
            backgroundColor = .clear
            borderColor = MDSSemanticColor.Stroke.Neutral.default
            iconColor = .clear
            textColor = MDSSemanticColor.Fg.Neutral.bold
        case (false, true):
            backgroundColor = MDSSemanticColor.Fg.Neutral.Ghost.disabled
            borderColor = .clear
            iconColor = MDSSemanticColor.Fg.Neutral.ghost
            textColor = MDSSemanticColor.Fg.Neutral.Default.disabled
        case (false, false):
            backgroundColor = .clear
            borderColor = MDSSemanticColor.Stroke.Neutral.Default.disabled
            iconColor = .clear
            textColor = MDSSemanticColor.Fg.Neutral.Default.disabled
        }
    }
}
