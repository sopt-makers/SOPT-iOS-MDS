//
//  MDSCheckboxView.swift
//  MDS
//

import SwiftUI

public struct MDSCheckboxView: View {
    private let title: String?
    private let size: MDSCheckboxSize
    private var color: MDSCheckboxColor<Color> {
        .init(isEnabled: isEnabled, isSelected: isSelected)
    }
    
    @Binding private var isSelected: Bool
    @Environment(\.isEnabled) private var isEnabled
    
    
    public init(_ title: String? = nil,
                size: MDSCheckboxSize,
                isSelected: Binding<Bool>) {
        self.size = size
        self.title = title
        self._isSelected = isSelected
    }

    public var body: some View {
        Button {
            isSelected.toggle()
        } label: {
            HStack(spacing: size.padding) {
                checkbox
                TitleView(title: title,
                          size: size,
                          textColor: color.textColor)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(MDSCheckboxButtonStyle())
    }
}

extension MDSCheckboxView {
    /// 체크박스 영역
    private var checkbox: some View {
        RoundedRectangle(cornerRadius: BaseRadius.Base.r4)
            .fill(color.backgroundColor)
            .overlay {
                RoundedRectangle(cornerRadius: BaseRadius.Base.r4)
                    .strokeBorder(color.borderColor, lineWidth: 1)
            }
            .overlay {
                if isSelected {
                    Image(uiImage: MDSIcon.checkOutlined.image)
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: size.iconSize, height: size.iconSize)
                        .foregroundStyle(color.iconColor)
                }
            }
            .frame(width: size.boxSize, height: size.boxSize)
            .frame(width: size.containerSize, height: size.containerSize)
    }
    
    /// title 영역
    private struct TitleView: View {
        let title: String?
        let size: MDSCheckboxSize
        let textColor: Color
        
        var body: some View {
            if let title {
                Text(title)
                    .typography(size.font)
                    .foregroundStyle(textColor)
                    .lineLimit(1)
            }
        }
    }
}

/// press했을 때 반투명해지는 효과를 제거
private extension MDSCheckboxView {
    struct MDSCheckboxButtonStyle: ButtonStyle {
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
        }
    }
}

@available(iOS 17.0, *)
#Preview {
    @Previewable @State var smallSelected = false
    @Previewable @State var largeSelected = true
    
    VStack {
        MDSCheckboxView("Label", size: .small, isSelected: $smallSelected)
        MDSCheckboxView("Label", size: .large, isSelected: $largeSelected)
        
        MDSCheckboxView(size: .large, isSelected: $largeSelected)
        
        MDSCheckboxView("Disabled", size: .large, isSelected: .constant(false))
            .disabled(true)
        
        MDSCheckboxView("Disabled", size: .large, isSelected: .constant(true))
            .disabled(true)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(MDSSemanticColor.Bg.Neutral.default)
}
