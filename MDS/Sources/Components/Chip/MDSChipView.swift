//
//  MDSChipView.swift
//  MDS
//
//  Created by 최주리 on 12/14/26.
//

import SwiftUI

public struct MDSChipView: View {
    
    @Environment(\.isEnabled) private var isEnabled
    
    private let size: MDSChipSize
    private let isSelected: Bool
    private let type: MDSChipVariant
    private let label: String
    private let prefixIcon: MDSIcon?
    private let suffixIcon: MDSIcon?
    private let action: (() -> Void)?
    
    private var colorToken: MDSChipColorToken<Color> {
        MDSChipColorToken(
            variant: type,
            isSelected: isSelected,
            isEnabled: isEnabled
        )
    }
    
    public init(
        _ label: String,
        size: MDSChipSize = .medium,
        isSelected: Bool = false,
        type: MDSChipVariant = .outlined,
        prefixIcon: MDSIcon? = nil,
        suffixIcon: MDSIcon? = nil,
        action: (() -> Void)? = nil
    ) {
        self.label = label
        self.size = size
        self.isSelected = isSelected
        self.type = type
        self.prefixIcon = prefixIcon
        self.suffixIcon = suffixIcon
        self.action = action
    }

    public var body: some View {
        if let action {
            Button(action: action) { chip }
                .buttonStyle(MDSNoEffectButtonStyle())
                .accessibilityAddTraits(isSelected ? .isSelected : [])
        } else {
            chip
        }
    }
}

extension MDSChipView {
    private var chip: some View {
        ChipView(
            label: label,
            size: size,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            colorToken: colorToken
        )
    }

    private struct ChipView: View {
        let label: String
        let size: MDSChipSize
        let prefixIcon: MDSIcon?
        let suffixIcon: MDSIcon?
        let colorToken: MDSChipColorToken<Color>

        var body: some View {
            HStack(spacing: size.iconGap) {
                if let prefixIcon { iconView(prefixIcon) }
                Text(label)
                    .typography(size.typography)
                    .lineLimit(1)
                if let suffixIcon { iconView(suffixIcon) }
            }
            .foregroundStyle(colorToken.foreground)
            .padding(.vertical, size.verticalPadding)
            .padding(.horizontal, size.horizontalPadding)
            .background(Capsule().fill(colorToken.background))
            .overlay {
                if let stroke = colorToken.stroke {
                    Capsule().strokeBorder(stroke, lineWidth: 1)
                }
            }
        }

        private func iconView(_ icon: MDSIcon) -> some View {
            Image(uiImage: icon.image)
                .renderingMode(.template)
                .resizable()
                .frame(width: size.iconSize, height: size.iconSize)
        }
    }
}
