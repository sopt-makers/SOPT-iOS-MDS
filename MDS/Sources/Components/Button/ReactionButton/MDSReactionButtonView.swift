//
//  MDSReactionButtonView.swift
//  MDS
//

import SwiftUI

public struct MDSReactionButtonView: View {
    
    @Environment(\.isEnabled) private var isEnabled: Bool
    
    private let size: MDSReactionButtonSize
    private let title: String
    private let icon: MDSIcon?
    private let iconTint: MDSIcon.Tint
    private let trailingIcon: MDSIcon?
    private let trailingIconTint: MDSIcon.Tint
    private let count: Int?
    private let isSelected: Bool
    private let action: () -> Void
    
    private var color: MDSReactionButtonColor<Color> {
        .init(isSelected: isSelected, isEnabled: isEnabled)
    }
    
    public init(size: MDSReactionButtonSize = .medium,
                title: String,
                icon: MDSIcon? = nil,
                iconTint: MDSIcon.Tint = .automatic,
                trailingIcon: MDSIcon? = nil,
                trailingIconTint: MDSIcon.Tint = .automatic,
                count: Int? = nil,
                isSelected: Bool = false,
                action: @escaping () -> Void
    ) {
        self.size = size
        self.title = title
        self.icon = icon
        self.iconTint = iconTint
        self.trailingIcon = trailingIcon
        self.trailingIconTint = trailingIconTint
        self.count = count
        self.isSelected = isSelected
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            HStack(alignment: .center, spacing: size.itemGap) {
                if let icon { iconView(icon.image, tint: iconTint) }
                
                textView(title)
                
                if let count { textView("\(count)") }
                
                if let trailingIcon { iconView(trailingIcon.image, tint: trailingIconTint) }
            }
            .foregroundStyle(color.foreground)
            .padding(.horizontal, size.horizontalPadding)
            .padding(.vertical, size.verticalPadding)
            .contentShape(Capsule())
            .background {
                if size != .xsmall { Capsule().fill(color.background) }
            }
            .overlay {
                if size != .xsmall { Capsule().strokeBorder(color.stroke, lineWidth: 1) }
            }
        }
        .buttonStyle(MDSReactionButtonStyle())
    }
}

extension MDSReactionButtonView {
    private func iconView(_ uiImage: UIImage, tint: MDSIcon.Tint) -> some View {
        Image(uiImage: uiImage)
            .renderingMode(tint == .original ? .original : .template)
            .resizable()
            .scaledToFit()
            .frame(width: size.iconSize, height: size.iconSize)
    }
    
    private func textView(_ title: String) -> some View {
        Text(title)
            .typography(size.typography)
            .lineLimit(1)
    }
    
    private struct MDSReactionButtonStyle: ButtonStyle {
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
        }
    }
}

@available(iOS 17.0, *)
#Preview {
    @Previewable @State var count = 12
    @Previewable @State var isSelected = false
    
    VStack(spacing: 16) {
        ForEach([MDSReactionButtonSize.xsmall, .small, .medium, .large], id: \.self) { size in
            MDSReactionButtonView(size: size,
                                  title: "Like",
                                  icon: .heartOutlined,
                                  trailingIcon: .heartFilled,
                                  count: count,
                                  isSelected: isSelected) {
                count += 1
                isSelected.toggle()
            }
        }
        MDSReactionButtonView(title: "Disabled", icon: .heartOutlined, count: 3) {}
            .disabled(true)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(.clear)
}
