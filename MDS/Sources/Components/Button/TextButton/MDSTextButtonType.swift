//
//  MDSTextButtonType.swift
//  MDS
//
//  Created by 최주리 on 6/3/26.
//

import SwiftUI
import UIKit

public extension MDSTextButton {
    typealias Variant = MDSTextButtonVariant
    typealias Size = MDSTextButtonSize
}

public enum MDSTextButtonVariant {
    case emphasis
    case `default`
}

public enum MDSTextButtonSize {
    case small
    case medium
}

extension MDSTextButtonSize {
    var iconSize: CGFloat {
        switch self {
        case .small: 16
        case .medium: 18
        }
    }
    
    var typography: MDSFont {
        switch self {
        case .small: Typography.label4
        case .medium: Typography.label3
        }
    }
}

struct MDSTextButtonColor<C> {
    let foreground: C
}

extension MDSTextButtonColor where C == UIColor {
    init(variant: MDSTextButtonVariant, isEnabled: Bool, isHighlighted: Bool, customForeground: UIColor?) {
        guard isEnabled else {
            foreground = SemanticColor.Fg.Neutral.Default.disabled
            return
        }
        
        if isHighlighted {
            foreground = SemanticColor.Fg.Neutral.default
            return
        }
        
        if let customForeground {
            foreground = customForeground
            return
        }
        
        switch variant {
        case .emphasis:
            foreground = SemanticColor.Fg.Neutral.bold
        case .default:
            foreground = SemanticColor.Fg.Neutral.default
        }
    }
}

extension MDSTextButtonColor where C == Color {
    init(variant: MDSTextButtonVariant, isEnabled: Bool, isHighlighted: Bool, customForeground: Color?) {
        guard isEnabled else {
            foreground = MDSSemanticColor.Fg.Neutral.Default.disabled
            return
        }
        
        if isHighlighted {
            foreground = MDSSemanticColor.Fg.Neutral.default
            return
        }
        
        if let customForeground {
            foreground = customForeground
            return
        }
        
        switch variant {
        case .emphasis:
            foreground = MDSSemanticColor.Fg.Neutral.bold
        case .default:
            foreground = MDSSemanticColor.Fg.Neutral.default
        }
    }
}
