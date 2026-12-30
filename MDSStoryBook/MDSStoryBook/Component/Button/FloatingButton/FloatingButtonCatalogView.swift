//
//  FloatingButtonCatalogView.swift
//  MDS
//

import SwiftUI
import MDS

struct FloatingButtonCatalogView: View {
    
    private let sizes: [(title: String, size: MDSFloatingButtonSize)] = [
        ("Default", .default),
        ("Extended", .extended)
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

extension FloatingButtonCatalogView {
    private func sizeSection(title: String, size: MDSFloatingButtonSize) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
            
            row(label: "Default", size: size)
            row(label: "Disabled", size: size, isEnabled: false)
        }
    }
    
    private func row(label: String,
                     size: MDSFloatingButtonSize,
                     isEnabled: Bool = true) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(.secondary)
            
            MDSFloatingButtonView(size: size,
                                  title: size == .extended ? "추가하기" : nil,
                                  icon: .plusOutlined) {}
                .accessibilityLabel("추가하기")
                .disabled(!isEnabled)
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(MDSSemanticColor.Bg.Dim.default, in: RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    FloatingButtonCatalogView()
}
