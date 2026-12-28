//
//  ChipCatalogView.swift
//  MDSStoryBook
//

import SwiftUI
import MDS

struct ChipCatalogView: View {

    private struct ChipCase: Identifiable {
        let title: String
        let type: MDSChipVariant
        var prefixIcon: MDSIcon?
        var suffixIcon: MDSIcon?
        var id: String { title }
    }

    private let cases: [ChipCase] = [
        ChipCase(title: "Outlined / No Icon", type: .outlined),
        ChipCase(title: "Outlined / Prefix + Suffix", type: .outlined, prefixIcon: .plusOutlined, suffixIcon: .chevronRightOutlined),
        ChipCase(title: "Solid / No Icon", type: .solid),
        ChipCase(title: "Solid / Prefix + Suffix", type: .solid, prefixIcon: .plusOutlined, suffixIcon: .chevronRightOutlined),
    ]

    @State private var selectedIDs: Set<String> = []

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                ForEach(cases) { item in
                    section(title: item.title) {
                        chipItem("탭하여 선택 상태 변경") {
                            chip(item, isSelected: selectedIDs.contains(item.id)) {
                                selectedIDs.formSymmetricDifference([item.id])
                            }
                        }
                        chipItem("항상 Selected 상태") {
                            chip(item, isSelected: true)
                        }
                        chipItem("항상 Disabled 상태") {
                            chip(item).disabled(true)
                        }
                    }
                }

                section(title: "Size") {
                    chipItem("Small") { MDSChipView("Chip", size: .small) }
                    chipItem("Medium") { MDSChipView("Chip", size: .medium) }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Chip")
    }
}

extension ChipCatalogView {
    private func chip(_ item: ChipCase, isSelected: Bool = false, action: (() -> Void)? = nil) -> some View {
        MDSChipView("CHIP",
                    isSelected: isSelected,
                    type: item.type,
                    prefixIcon: item.prefixIcon,
                    suffixIcon: item.suffixIcon,
                    action: action)
    }

    private func section<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16, content: content)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 20)
            }
            .background(MDSSemanticColor.Bg.Dim.default,
                        in: RoundedRectangle(cornerRadius: 12))
        }
    }

    private func chipItem<Content: View>(_ description: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 12) {
            content()
            Text(description)
                .font(.system(size: 11))
                .foregroundStyle(MDSSemanticColor.Fg.Neutral.subtle)
        }
    }
}

#Preview {
    NavigationStack { ChipCatalogView() }
}
