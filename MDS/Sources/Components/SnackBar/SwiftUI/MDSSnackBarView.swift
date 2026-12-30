//
//  MDSSnackBarView.swift
//  MDS
//

import SwiftUI

public struct MDSSnackBarView: View {
    private let style: MDSSnackBarStyle
    private let text: String
    private let buttonTitle: String?
    private let action: (() -> Void)?
    
    private var color: MDSSnackBarColor<Color> {
        .init(style: style)
    }
    
    public init(style: MDSSnackBarStyle,
                text: String,
                buttonTitle: String? = nil,
                action: (() -> Void)? = nil) {
        self.style = style
        self.text = text
        self.buttonTitle = buttonTitle
        self.action = action
    }
    
    public var body: some View {
        HStack {
            HStack(spacing: 8) {
                if let icon = style.icon {
                    Image(uiImage: icon.image)
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(color.icon)
                        .frame(width: 20, height: 20)
                }
                
                Text(text)
                    .typography(Typography.label3)
                    .foregroundStyle(color.text)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            if let buttonTitle, let action {
                MDSTextButtonView()
                    .foregroundStyle(color.button)
            }
        }
        .padding(.vertical, BaseSpacing.Base.s14)
        .padding(.horizontal, BaseSpacing.Base.s16)
        .frame(maxWidth: .infinity, minHeight: 48)
        .background(color.background,
                    in: RoundedRectangle(cornerRadius: BaseRadius.Base.r14))
    }
}

#Preview {
    VStack(spacing: 12) {
        
        Spacer()
        
        ForEach(MDSSnackBarStyle.allCases, id: \.self) { style in
            MDSSnackBarView(style: style,
                            text: "\(style.rawValue) SnackBar",
                            buttonTitle: "버튼",
                            action: {})
        }
        
        Spacer()
        
        ForEach(MDSSnackBarStyle.allCases, id: \.self) { style in
            MDSSnackBarView(style: style,
                            text: "\(style.rawValue) SnackBar",
                            buttonTitle: "버튼입니다",
                            action: {
                print("\(style.rawValue) 버튼")
            })
        }
        
        Spacer()
    }
    .padding(.horizontal, BaseSpacing.Base.s20)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(MDSSemanticColor.Bg.Neutral.default)
}
