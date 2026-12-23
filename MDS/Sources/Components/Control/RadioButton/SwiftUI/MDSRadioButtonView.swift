//
//  MDSRadioButtonView.swift
//  MDS
//

import SwiftUI

public struct MDSRadioButtonView: View {
    private let title: String?
    private let isSelected: Bool
    private let size: MDSRadioButtonSize
    private let action: () -> Void
    private var color: MDSRadioButtonColor<Color> {
        .init(isEnabled: isEnabled, isSelected: isSelected)
    }
    
    @Environment(\.isEnabled) private var isEnabled: Bool
    
    public init(_ title: String? = nil,
                isSelected: Bool,
                size: MDSRadioButtonSize,
                action: @escaping () -> Void
    ) {
        self.title = title
        self.isSelected = isSelected
        self.size = size
        self.action = action
    }
    
    public var body: some View {
        HStack(alignment: .center, spacing: size.gap) {
            CircleView(size: size, color: color)
            
            if let title {
                TitleView(title: title, size: size, textColor: color.labelColor)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            guard !isSelected else { return }
            action()
        }
    }
}

private struct CircleView: View {
    let size: MDSRadioButtonSize
    let color: MDSRadioButtonColor<Color>
    
    var body: some View {
        Circle()
            .fill(color.circleFillColor)
            .overlay {
                Circle().strokeBorder(color.circleBorderColor,
                                      lineWidth: color.circleBorderWidth)
            }
            .overlay {
                Circle()
                    .fill(color.dotColor)
                    .frame(width: size.dotSize, height: size.dotSize)
            }
            .frame(width: size.circleSize, height: size.circleSize)
    }
}

private struct TitleView: View {
    let title: String
    let size: MDSRadioButtonSize
    let textColor: Color
    
    var body: some View {
        Text(title)
            .typography(size.typography)
            .foregroundStyle(textColor)
            .lineLimit(1)
    }
}

@available(iOS 17.0, *)
#Preview {
    @Previewable @State var smallSelectedIndex = 0
    @Previewable @State var largeSelectedIndex = 0
    
    VStack(alignment: .leading) {
        
        Spacer()
        
        Text("Small")
            .foregroundStyle(.white)
            .font(.system(size: 16, weight: .bold))
        
        ForEach(0..<4, id: \.self) { index in
            MDSRadioButtonView("Option \(index + 1)",
                               isSelected: smallSelectedIndex == index,
                               size: .small) {
                smallSelectedIndex = index
            }
            .disabled(index >= 2)
        }
        
        Spacer()
        
        Text("Large")
            .foregroundStyle(.white)
            .font(.system(size: 16, weight: .bold))
        ForEach(0..<4, id: \.self) { index in
            MDSRadioButtonView("Option \(index + 1)",
                               isSelected: largeSelectedIndex == index,
                               size: .large) {
                largeSelectedIndex = index
            }
            .disabled(index >= 2)
        }
        
        Spacer()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(MDSSemanticColor.Bg.Neutral.default)
}
