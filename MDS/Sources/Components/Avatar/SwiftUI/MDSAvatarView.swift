//
//  MDSAvatarView.swift
//  MDS
//

import SwiftUI

public struct MDSAvatarView: View {
    private let size: MDSAvatarSize
    private let variant: MDSAvatarVariant
    private let imageURL: URL?
    private let hasStroke: Bool
    private let strokeColor: Color

    public init(
        size: MDSAvatarSize,
        variant: MDSAvatarVariant = .ghost,
        imageURL: URL? = nil,
        hasStroke: Bool = false,
        strokeColor: Color = MDSSemanticColor.Stroke.Secondary.default
    ) {
        self.size = size
        self.variant = variant
        self.imageURL = imageURL
        self.hasStroke = hasStroke
        self.strokeColor = strokeColor
    }
    
    public var body: some View {
        MDSProfileImage(size: size,
                        imageURL: imageURL,
                        placeholderTint: iconTintColor)
            .frame(width: size.rawValue, height: size.rawValue)
            .background(backgroundColor)
            .clipShape(Circle())
            .contentShape(Circle())
            .overlay {
                if hasStroke {
                    Circle().strokeBorder(strokeColor,
                                          lineWidth: size.strokeWeight)
                }
            }
    }

    // MARK: - Variant Appearance

    private var backgroundColor: Color {
        switch variant {
        case .ghost: return MDSSemanticColor.Bg.Neutral.ghost
        case .subtle: return MDSSemanticColor.Bg.Neutral.subtle
        }
    }

    private var iconTintColor: Color {
        MDSSemanticColor.Fg.Neutral.ghost
    }
}

#Preview {
    MDSAvatarView(size: .s120, variant: .subtle)
    MDSAvatarView(size: .s80, variant: .subtle, hasStroke: true)
    MDSAvatarView(size: .s180, variant: .subtle, hasStroke: true, strokeColor: MDSSemanticColor.Stroke.Brand.default)
}
