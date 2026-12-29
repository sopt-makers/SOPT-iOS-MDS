//
//  ReactionButtonCatalogView.swift
//  MDS
//

import SwiftUI
import MDS

struct ReactionButtonCatalogView: View {
    
    private let sizes: [(title: String, size: MDSReactionButtonSize)] = [
        ("XSmall", .xsmall),
        ("Small", .small),
        ("Medium", .medium),
        ("Large", .large)
    ]
    
    /// 탭해서 토글된 버튼의 id 집합 (기본 선택 상태와 XOR 해서 isSelected 결정)
    @State private var toggledIDs: Set<String> = []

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

extension ReactionButtonCatalogView {
    private func sizeSection(title: String, size: MDSReactionButtonSize) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
            
            row(label: "Default", size: size)
            row(label: "Selected", size: size, isSelected: true)
            row(label: "Disabled", size: size, isEnabled: false)
        }
    }
    
    private func row(label: String,
                     size: MDSReactionButtonSize,
                     isSelected: Bool = false,
                     isEnabled: Bool = true) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(.secondary)
            
            VStack(alignment: .leading, spacing: 12) {
                button(id: "\(size)-\(label)-0",
                       size: size,
                       isSelected: isSelected,
                       icon: .plusOutlined,
                       trailingIcon: .chevronRightOutlined,
                       count: 12)
                button(id: "\(size)-\(label)-1",
                       size: size,
                       isSelected: isSelected,
                       icon: .plusOutlined)
                button(id: "\(size)-\(label)-2",
                       size: size,
                       isSelected: isSelected,
                       trailingIcon: .chevronRightOutlined)
            }
            .disabled(!isEnabled)
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(MDSSemanticColor.Bg.Neutral.ghost, in: RoundedRectangle(cornerRadius: 12))
        }
    }
    
    private func button(id: String,
                        size: MDSReactionButtonSize,
                        isSelected: Bool,
                        icon: MDSIcon? = nil,
                        trailingIcon: MDSIcon? = nil,
                        count: Int? = nil) -> some View {
        MDSReactionButtonView(size: size,
                              title: "button",
                              icon: icon,
                              trailingIcon: trailingIcon,
                              count: count,
                              isSelected: isSelected != toggledIDs.contains(id)) {
            if toggledIDs.contains(id) {
                toggledIDs.remove(id)
            } else {
                toggledIDs.insert(id)
            }
        }
    }
}

#Preview {
    ReactionButtonCatalogView()
}
