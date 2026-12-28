//
//  MDSActionButtonView.swift
//  MDS
//

import SwiftUI

public struct MDSActionButtonView: View {

    private let variant: MDSActionButtonVariant
    private let size: MDSActionButtonSize
    private let title: String?
    private let action: () -> Void
    private let prefixIcon: MDSIcon?
    private let prefixIconTint: MDSIcon.Tint
    private let suffixIcon: MDSIcon?
    private let suffixIconTint: MDSIcon.Tint
    private let isFullWidth: Bool

    public init(variant: MDSActionButtonVariant,
                size: MDSActionButtonSize,
                title: String?,
                prefixIcon: MDSIcon? = nil,
                prefixIconTint: MDSIcon.Tint = .automatic,
                suffixIcon: MDSIcon? = nil,
                suffixIconTint: MDSIcon.Tint = .automatic,
                isFullWidth: Bool = false,
                action: @escaping () -> Void
    ) {
        self.variant = variant
        self.size = size
        self.title = title
        self.action = action
        self.prefixIcon = prefixIcon
        self.prefixIconTint = prefixIconTint
        self.suffixIcon = suffixIcon
        self.suffixIconTint = suffixIconTint
        self.isFullWidth = isFullWidth
    }

    public var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: size.iconGap) {
                if let prefixIcon { iconView(prefixIcon, tint: prefixIconTint) }

                if let title {
                    Text(title)
                        .typography(size.typography)
                        .lineLimit(1)
                }

                if let suffixIcon { iconView(suffixIcon, tint: suffixIconTint) }
            }
            .frame(maxWidth: isFullWidth ? .infinity : nil)
        }
        .buttonStyle(MDSActionButtonStyle(variant: variant, size: size))
    }

    private func iconView(_ icon: MDSIcon, tint: MDSIcon.Tint) -> some View {
        Image(uiImage: icon.image)
            .renderingMode(tint == .original ? .original : .template)
            .resizable()
            .frame(width: size.iconSize, height: size.iconSize)
    }
}

extension MDSActionButtonView {
    private struct MDSActionButtonStyle: ButtonStyle {
        @Environment(\.isEnabled) private var isEnabled
        let variant: MDSActionButtonVariant
        let size: MDSActionButtonSize
        
        func makeBody(configuration: Configuration) -> some View {
            let color = MDSActionButtonColor<Color>(variant: variant,
                                                    isHighlighted: configuration.isPressed,
                                                    isEnabled: isEnabled)
            
            configuration.label
                .foregroundStyle(color.foreground)
                .padding(.vertical, size.verticalPadding)
                .padding(.horizontal, size.horizontalPadding)
                .frame(height: size.height)
                .contentShape(RoundedRectangle(cornerRadius: size.cornerRadius))
                .background(
                    RoundedRectangle(cornerRadius: size.cornerRadius)
                        .fill(color.background)
                )
        }
    }

}

#Preview {
    let action = { print("AAA") }
    VStack {
        HStack {
            MDSActionButtonView(variant: .primary,
                                size: .medium,
                                title: "Button",
                                prefixIcon:  MDSIcon.plusOutlined,
                                suffixIcon: MDSIcon.chevronRightOutlined,
                                action: action)
            
            MDSActionButtonView(variant: .primary,
                                size: .medium,
                                title: "Button",
                                prefixIcon:  MDSIcon.plusOutlined,
                                suffixIcon: MDSIcon.chevronRightOutlined,
                                action: action)
        }
        
        HStack {
            MDSActionButtonView(variant: .secondary,
                                size: .medium,
                                title: "Button",
                                prefixIcon:  MDSIcon.plusOutlined,
                                suffixIcon: MDSIcon.chevronRightOutlined,
                                action: action)
            
            MDSActionButtonView(variant: .secondary,
                                size: .medium,
                                title: "Button",
                                prefixIcon:  MDSIcon.plusOutlined,
                                suffixIcon: MDSIcon.chevronRightOutlined,
                                action: action)
        }
        
        HStack {
            MDSActionButtonView(variant: .danger,
                                size: .medium,
                                title: "Button",
                                prefixIcon:  MDSIcon.plusOutlined,
                                suffixIcon: MDSIcon.chevronRightOutlined,
                                action: action)
            
            MDSActionButtonView(variant: .danger,
                                size: .medium,
                                title: "Button",
                                prefixIcon:  MDSIcon.plusOutlined,
                                suffixIcon: MDSIcon.chevronRightOutlined,
                                action: action)
        }
        
        HStack {
            MDSActionButtonView(variant: .danger,
                                size: .medium,
                                title: "Button",
                                prefixIcon:  MDSIcon.plusOutlined,
                                suffixIcon: MDSIcon.chevronRightOutlined,
                                action: action)
            .disabled(true)
            
            MDSActionButtonView(variant: .danger,
                                size: .medium,
                                title: "Button",
                                prefixIcon:  MDSIcon.plusOutlined,
                                suffixIcon: MDSIcon.chevronRightOutlined,
                                action: action)
            .disabled(true)
        }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(MDSSemanticColor.Bg.Neutral.default)
}
