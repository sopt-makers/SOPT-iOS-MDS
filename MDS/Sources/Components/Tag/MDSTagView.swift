//
//  MDSTagView.swift
//  MDS
//
//  Created by 최주리 on 12/21/26.
//

import SwiftUI

public struct MDSTagView: View {
    
    private let label: String
    private let size: MDSTagSize
    private let shape: MDSTagShape
    private let variant: MDSTagVariant
    private let style: MDSTagStyle
    private let icon: MDSIcon?
    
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
        HStack(spacing: size.iconGap) {
            if let icon { iconView(icon) }
            Text(label)
                .typography(size.typography)
                .lineLimit(1)
        }
        .foregroundStyle(colorToken.foreground)
        .padding(.vertical, size.verticalPadding)
        .padding(.horizontal, size.horizontalPadding)
        .background(backgroundShape.fill(colorToken.background))
    }
}

extension MDSTagView {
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
