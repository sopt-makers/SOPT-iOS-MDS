//
//  MDSTagView.swift
//  MDS
//
//  Created by 최주리 on 12/21/26.
//

import SwiftUI

public struct MDSTagView: View {
    
    let label: String
    let size: MDSTagSize
    let shape: MDSTagShape
    let variant: MDSTagVariant
    let style: MDSTagStyle
    let icon: MDSIcon?
    
    private var colorToken: MDSTagColorToken<Color> {
        MDSTagColorToken(
            variant: variant,
            style: style
        )
    }
    
    public init(
        _ label: String,
        size: MDSTagSize = .medium,
        shape: MDSTagShape = .pill,
        variant: MDSTagVariant = .default,
        style: MDSTagStyle = .solid,
        icon: MDSIcon? = nil
    ) {
        self.label = label
        self.size = size
        self.shape = shape
        self.variant = variant
        self.style = style
        self.icon = icon
    }

    public var body: some View {
        TagView(
            label: label,
            size: size,
            shape: shape,
            icon: icon,
            colorToken: colorToken
        )
    }
}

extension MDSTagView {
    private struct TagView: View {
        let label: String
        let size: MDSTagSize
        let shape: MDSTagShape
        let icon: MDSIcon?
        let colorToken: MDSTagColorToken<Color>

        var body: some View {
            HStack(spacing: size.iconGap) {
                if let icon { iconView(icon) }
                Text(label)
                    .typography(size.typography)
            }
            .foregroundStyle(colorToken.foreground)
            .padding(.vertical, size.verticalPadding)
            .padding(.horizontal, size.horizontalPadding)
            .background(backgroundShape.fill(colorToken.background))
        }

        private func iconView(_ icon: MDSIcon) -> some View {
            Image(uiImage: icon.image)
                .renderingMode(.template)
                .resizable()
                .frame(width: size.iconSize, height: size.iconSize)
        }
        
        private var backgroundShape: AnyShape {
            switch shape {
            case .rect: AnyShape(RoundedRectangle(cornerRadius: BaseRadius.Base.r4))
            case .pill: AnyShape(Capsule())
            }
        }
    }
}

#Preview("Variant, Style") {
    let variants: [MDSTagVariant] = [.default, .primary, .secondary]

    VStack(spacing: 16) {
        ForEach(variants, id: \.self) { variant in
            HStack(spacing: 16) {
                MDSTagView("TAG", variant: variant, style: .solid)
                MDSTagView("TAG", variant: variant, style: .subtle)
                MDSTagView("TAG", variant: variant, icon: .plusOutlined)
            }
        }
    }
    .padding()
}

#Preview("Size, Shape") {
    VStack(spacing: 16) {
        HStack(spacing: 16) {
            MDSTagView("TAG", size: .small, shape: .pill)
            MDSTagView("TAG", size: .medium, shape: .pill)
        }
        HStack(spacing: 16) {
            MDSTagView("TAG", size: .small, shape: .rect)
            MDSTagView("TAG", size: .medium, shape: .rect)
        }
    }
    .padding()
}
