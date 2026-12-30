//
//  MDSFloatingButtonView.swift
//  MDS
//
//  Created by 최주리 on 12/30/26.
//

import SwiftUI

public struct MDSFloatingButtonView: View {
    
    private let size: MDSFloatingButtonSize
    private let title: String?
    private let icon: MDSIcon?
    private let iconTint: MDSIcon.Tint
    private let action: () -> Void
    
    public init(
        size: MDSFloatingButtonSize = .default,
        title: String? = nil,
        icon: MDSIcon? = nil,
        iconTint: MDSIcon.Tint = .automatic,
        action: @escaping () -> Void
    ) {
        self.size = size
        self.title = title
        self.icon = icon
        self.iconTint = iconTint
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: size.iconGap) {
                if let icon { iconView(icon, tint: iconTint) }

                if size == .extended, let title, !title.isEmpty {
                    Text(title)
                        .typography(size.typography)
                        .lineLimit(1)
                }
            }
        }
        .buttonStyle(MDSFloatingButtonStyle(size: size))
    }
}

extension MDSFloatingButtonView {
    private func iconView(_ icon: MDSIcon, tint: MDSIcon.Tint) -> some View {
        Image(uiImage: icon.image)
            .renderingMode(tint == .original ? .original : .template)
            .resizable()
            .scaledToFit()
            .frame(width: size.iconSize, height: size.iconSize)
    }
    
    private struct MDSFloatingButtonStyle: ButtonStyle {
        @Environment(\.isEnabled) private var isEnabled
        let size: MDSFloatingButtonSize
        
        func makeBody(configuration: Configuration) -> some View {
            let color = MDSFloatingButtonColor<Color>(isHighlighted: configuration.isPressed,
                                                      isEnabled: isEnabled)
            
            configuration.label
                .foregroundStyle(color.foreground)
                .padding(.vertical, size.verticalPadding)
                .padding(.horizontal, size.horizontalPadding)
                .frame(width: size == .default ? size.height : nil, height: size.height)
                .contentShape(RoundedRectangle(cornerRadius: size.cornerRadius))
                .background(
                    RoundedRectangle(cornerRadius: size.cornerRadius)
                        .fill(color.background)
                )
        }
    }
}
