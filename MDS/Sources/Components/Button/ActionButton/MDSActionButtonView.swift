//
//  MDSActionButtonView.swift
//  MDS
//

import SwiftUI

public struct MDSActionButtonView: View {
    
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.isFocused) private var isFocused
    
    private let variant: MDSActionButtonVariant
    private let size: MDSActionButtonSize
    private let title: String?
    private let action: () -> Void
    
    private let prefixIcon: MDSIcon?
    private let prefixIconTint: MDSIcon.Tint = .automatic
    
    private let suffixIcon: MDSIcon?
    private let suffixIconTint: MDSIcon.Tint = .automatic
    
    private var color: MDSActionButtonColor<Color> {
        .init(variant: self.variant,
              isFocused: self.isFocused,
              isEnabled: self.isEnabled)
    }
    
    public init(variant: MDSActionButtonVariant,
                size: MDSActionButtonSize,
                title: String?,
                action: @escaping () -> Void,
                prefixIcon: MDSIcon?,
                suffixIcon: MDSIcon?
    ) {
        self.variant = variant
        self.size = size
        self.title = title
        self.action = action
        self.prefixIcon = prefixIcon
        self.suffixIcon = suffixIcon
    }
    
    public var body: some View {
        Button {
            self.action()
        } label: {
            HStack(alignment: .center, spacing: size.iconGap) {
                if let prefixIcon {
                    Image(uiImage: prefixIcon.image)
                        .renderingMode(.template)
                        .scaledToFit()
                        .foregroundStyle(color.foreground)
                        .frame(width: size.iconSize, height: size.iconSize)
                }
                
                if let title {
                    Text(title)
                        .typography(size.typography)
                        .foregroundStyle(color.foreground)
                }
                
                if let suffixIcon {
                    Image(uiImage: suffixIcon.image)
                        .renderingMode(.template)
                        .scaledToFit()
                        .foregroundStyle(color.foreground)
                        .frame(width: size.iconSize, height: size.iconSize)
                }
            }
            .padding(EdgeInsets(top: size.verticalPadding,
                                leading: size.horizontalPadding,
                                bottom: size.verticalPadding,
                                trailing: size.horizontalPadding))
            .frame(height: size.height)
            .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius,
                                        style: .circular))
            .background(RoundedRectangle(cornerRadius: size.cornerRadius)
                .fill(color.background)
            )
        }
    }
}

#Preview {
    var action = { print("AAA") }
    HStack {
        MDSActionButtonView(variant: .primary,
                            size: .medium,
                            title: "Button",
                            action: action,
                            prefixIcon:  MDSIcon.plusOutlined,
                            suffixIcon: MDSIcon.chevronRightOutlined)
        
        MDSActionButtonView(variant: .primary,
                            size: .medium,
                            title: "Button",
                            action: action,
                            prefixIcon:  MDSIcon.plusOutlined,
                            suffixIcon: MDSIcon.chevronRightOutlined)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(MDSSemanticColor.Bg.Neutral.default)
}
