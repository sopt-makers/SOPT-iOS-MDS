//
//  MDSToggleType.swift
//  MDS
//
//  Created by 최주리 on 6/14/26.
//

import UIKit
import SwiftUI

public extension MDSToggle {
    typealias Size = MDSToggleSize
}

public enum MDSToggleSize {
    case small, large

    var width: CGFloat {
        switch self {
        case .small: return 26
        case .large: return 36
        }
    }

    var height: CGFloat {
        switch self {
        case .small: return 16
        case .large: return 20
        }
    }

    var thumbSize: CGFloat {
        switch self {
        case .small: return 12
        case .large: return 16
        }
    }

    var thumbPadding: CGFloat {
        BaseSpacing.Base.s2
    }
}

// MARK: - Color Token

struct MDSToggleColorToken<C> {
    let track: C
    let thumb: C
}

extension MDSToggleColorToken where C == UIColor {
    init(isEnabled: Bool, isOn: Bool) {
        switch (isEnabled, isOn) {
        case (true, true):
            track = SemanticColor.Fg.Secondary.default
            thumb = SemanticColor.Fg.Neutral.bold
        case (true, false):
            track = SemanticColor.Fg.Neutral.ghost
            thumb = SemanticColor.Fg.Neutral.bold
        case (false, _):
            track = SemanticColor.Fg.Neutral.Ghost.disabled
            thumb = SemanticColor.Fg.Neutral.Default.disabled
        }
    }
}

extension MDSToggleColorToken where C == Color {
    init(isEnabled: Bool, isOn: Bool) {
        switch (isEnabled, isOn) {
        case (true, true):
            track = MDSSemanticColor.Fg.Secondary.default
            thumb = MDSSemanticColor.Fg.Neutral.bold
        case (true, false):
            track = MDSSemanticColor.Fg.Neutral.ghost
            thumb = MDSSemanticColor.Fg.Neutral.bold
        case (false, _):
            track = MDSSemanticColor.Fg.Neutral.Ghost.disabled
            thumb = MDSSemanticColor.Fg.Neutral.Default.disabled
        }
    }
}
