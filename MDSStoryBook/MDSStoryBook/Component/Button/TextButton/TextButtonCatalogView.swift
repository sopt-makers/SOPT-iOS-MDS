//
//  TextButtonCatalogView.swift
//  MDS
//

import SwiftUI
import MDS

struct TextButtonCatalogView: View {
    
    private let sizes: [(title: String, size: MDSTextButtonSize)] = [
        ("Small", .small),
        ("Medium", .medium)
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                ForEach(sizes, id: \.size) { item in
                    sizeSection(title: item.title, size: item.size)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 40)
        }
        .background(Color(.systemGroupedBackground))
    }
}

extension TextButtonCatalogView {
    private func sizeSection(title: String, size: MDSTextButtonSize) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
            
            row(label: "Emphasis", variant: .emphasis, size: size)
            row(label: "Default", variant: .default, size: size)
            row(label: "Custom Color", variant: .default, size: size, titleColor: MDSSemanticColor.Fg.Secondary.default)
            row(label: "Disabled", variant: .default, size: size, isEnabled: false)
        }
    }
    
    private func row(label: String,
                     variant: MDSTextButtonVariant,
                     size: MDSTextButtonSize,
                     titleColor: Color? = nil,
                     isEnabled: Bool = true) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(.secondary)
            
            HStack(spacing: 20) {
                MDSTextButtonView(variant: variant, size: size, title: "Text button", titleColor: titleColor) {}
                MDSTextButtonView(variant: variant,
                                  size: size,
                                  title: "Text button",
                                  icon: .chevronRightOutlined,
                                  titleColor: titleColor) {}
            }
            .disabled(!isEnabled)
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(MDSSemanticColor.Bg.Dim.default, in: RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    TextButtonCatalogView()
}
