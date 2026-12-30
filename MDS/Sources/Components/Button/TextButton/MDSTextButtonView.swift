//
//  MDSTextButtonView.swift
//  MDS
//
//  Created by 최주리 on 12/30/26.
//

import SwiftUI

public struct MDSTextButtonView: View {
    
    private let variant: MDSTextButtonVariant
    private let size: MDSTextButtonSize
    private let title: String
    private let icon: MDSIcon?
    private let titleColor: Color?
    private let action: () -> Void
    
    public init(
        variant: MDSTextButtonVariant = .default,
        size: MDSTextButtonSize = .medium,
        title: String,
        icon: MDSIcon? = nil,
        titleColor: Color? = nil,
        action: @escaping () -> Void
    ) {
        self.variant = variant
        self.size = size
        self.title = title
        self.icon = icon
        self.titleColor = titleColor
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: 0) {
                Text(title)
                    .typography(size.typography)
                    .lineLimit(1)

                if let icon { icon.view(size: size.iconSize) }
            }
        }
        .buttonStyle(MDSTextButtonStyle(variant: variant, titleColor: titleColor))
    }
}

extension MDSTextButtonView {
    private struct MDSTextButtonStyle: ButtonStyle {
        @Environment(\.isEnabled) private var isEnabled
        
        let variant: MDSTextButtonVariant
        let titleColor: Color?
        
        func makeBody(configuration: Configuration) -> some View {
            let color = MDSTextButtonColor<Color>(
                variant: variant,
                isEnabled: isEnabled,
                isHighlighted: configuration.isPressed,
                customForeground: titleColor
            )
            
            configuration.label
                .foregroundStyle(color.foreground)
                .contentShape(Rectangle())
        }
    }
}
