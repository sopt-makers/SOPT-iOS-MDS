//
//  MDSAvatarType.swift
//  MDS
//

import CoreGraphics

public enum MDSAvatarVariant {
    case ghost
    case subtle
}

// 24, 32, 48, 56, 72, 80, 120, 180 (단위: pt)
public enum MDSAvatarSize: CGFloat, CaseIterable {
    case s24 = 24
    case s32 = 32
    case s48 = 48
    case s56 = 56
    case s72 = 72
    case s80 = 80
    case s120 = 120
    case s180 = 180
    
    var strokeWeight: CGFloat {
        switch self {
        case .s24, .s32: return 1
        case .s48, .s56: return 2
        case .s72, .s80, .s120: return 3
        case .s180: return 4
        }
    }
}
