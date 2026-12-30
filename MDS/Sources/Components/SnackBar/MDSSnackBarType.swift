//
//  MDSSnackBarType.swift
//  MDS
//
//  Created by 최주리 on 10/1/26.
//

import SwiftUI
import UIKit

public extension MDSSnackBar {
    typealias Style = MDSSnackBarStyle
}

public enum MDSSnackBarStyle: String, CaseIterable {
    case `default`
    case success
    case alert
    case error
    
    var icon: MDSIcon? {
        switch self {
        case .default: nil
        case .success: .checkCircleFilled
        default: .alertCircleFilled
        }
    }
}

// MARK: - Color Token

struct MDSSnackBarColor<C> {
    let background: C
    let text: C
    let button: C
    let icon: C
}

extension MDSSnackBarColor where C == UIColor {
    init(style: MDSSnackBar.Style) {
        background = SemanticColor.Bg.Neutral.inverse
        text = SemanticColor.Fg.Neutral.inverse
        button = SemanticColor.Fg.Secondary.default

        switch style {
        case .default: icon = .clear
        case .success: icon = SemanticColor.Fg.Success.default
        case .alert: icon = SemanticColor.Fg.Attention.default
        case .error: icon = SemanticColor.Fg.Danger.default
        }
    }
}

extension MDSSnackBarColor where C == Color {
    init(style: MDSSnackBar.Style) {
        background = MDSSemanticColor.Bg.Neutral.inverse
        text = MDSSemanticColor.Fg.Neutral.inverse
        button = MDSSemanticColor.Fg.Secondary.default

        switch style {
        case .default: icon = .clear
        case .success: icon = MDSSemanticColor.Fg.Success.default
        case .alert: icon = MDSSemanticColor.Fg.Attention.default
        case .error: icon = MDSSemanticColor.Fg.Danger.default
        }
    }
}
