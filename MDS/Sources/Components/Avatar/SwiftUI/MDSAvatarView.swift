//
//  MDSAvatarView.swift
//  MDS
//

import SwiftUI

public struct MDSAvatarView<Content: View>: View {
    private let size: MDSAvatarSize
    private let variant: MDSAvatarVariant
    private let hasStroke: Bool
    private let strokeColor: Color
    private let content: Content

    public init(
        size: MDSAvatarSize,
        variant: MDSAvatarVariant = .ghost,
        hasStroke: Bool = false,
        strokeColor: Color = MDSSemanticColor.Stroke.Secondary.default,
        @ViewBuilder content: () -> Content
    ) {
        self.size = size
        self.variant = variant
        self.hasStroke = hasStroke
        self.strokeColor = strokeColor
        self.content = content()
    }
    
    public var body: some View {
        ZStack {
            Self.placeholder(size: size)
            content
        }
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
    
    private static func placeholder(size: MDSAvatarSize) -> some View {
        Image(uiImage: MDSIcon.userFilled.image)
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .foregroundStyle(MDSSemanticColor.Fg.Neutral.ghost)
            .frame(width: size.rawValue / 2, height: size.rawValue / 2)
    }
}

// MARK: - EmptyView일 때

extension MDSAvatarView where Content == EmptyView {
    public init(size: MDSAvatarSize,
                variant: MDSAvatarVariant = .ghost,
                hasStroke: Bool = false,
                strokeColor: Color = MDSSemanticColor.Stroke.Secondary.default) {
        self.init(size: size,
                  variant: variant,
                  hasStroke: hasStroke,
                  strokeColor: strokeColor) {
            EmptyView()
        }
    }
}

// MARK: - ImageURL을 사용할 때
/// AsyncImage는 AsyncImage<_ConditionalContent<..., ...>> 타입이 되기 때문에 타입을 특정하기 어렵다.
/// 따라서 AnyView로 감싸서 사용한다.

extension MDSAvatarView where Content == AnyView {
    public init(size: MDSAvatarSize,
                variant: MDSAvatarVariant = .ghost,
                imageURL: URL?,
                hasStroke: Bool = false,
                strokeColor: Color = MDSSemanticColor.Stroke.Secondary.default) {
        self.init(size: size,
                  variant: variant,
                  hasStroke: hasStroke,
                  strokeColor: strokeColor) {
            AnyView(
                AsyncImage(url: imageURL) {
                    $0.resizable().scaledToFill()
                } placeholder: {
                    Self.placeholder(size: size)
                }
            )
        }
    }
}

#Preview("Fallback, 전체 사이즈") {
    VStack(spacing: 16) {
        ForEach(MDSAvatarSize.allCases, id: \.self) { size in
            MDSAvatarView(size: size, variant: .subtle)
        }
    }
    .padding()
}

#Preview("Stroke") {
    VStack(spacing: 16) {
        MDSAvatarView(size: .s80, variant: .ghost, hasStroke: true)
        MDSAvatarView(size: .s80, variant: .ghost, hasStroke: true,
                      strokeColor: MDSSemanticColor.Stroke.Brand.default)
    }
    .padding()
}

#Preview("Image (content)") {
    MDSAvatarView(size: .s80) {
        Image(systemName: "person.crop.circle.fill")
            .resizable()
            .scaledToFill()
    }
    .padding()
}

#Preview("Dark") {
    VStack(spacing: 16) {
        MDSAvatarView(size: .s80, variant: .ghost)
        MDSAvatarView(size: .s80, variant: .subtle, hasStroke: true)
    }
    .padding()
    .preferredColorScheme(.dark)
}
