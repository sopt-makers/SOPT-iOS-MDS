//
//  TagCatalogView.swift
//  MDSStoryBook
//

import SwiftUI
import MDS

struct TagCatalogView: View {

    private struct TagCase: Identifiable {
        let title: String
        let variant: MDSTagVariant
        let style: MDSTagStyle
        var id: String { title }
    }

    private let cases: [TagCase] = [
        TagCase(title: "Default / Solid", variant: .default, style: .solid),
        TagCase(title: "Default / Subtle", variant: .default, style: .subtle),
        TagCase(title: "Primary / Solid", variant: .primary, style: .solid),
        TagCase(title: "Primary / Subtle", variant: .primary, style: .subtle),
        TagCase(title: "Secondary / Solid", variant: .secondary, style: .solid),
        TagCase(title: "Secondary / Subtle", variant: .secondary, style: .subtle),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                sizeSection(title: "Small (h=24)", size: .small)
                sizeSection(title: "Medium (h=26)", size: .medium)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Tag")
    }
}

extension TagCatalogView {
    private func sizeSection(title: String, size: MDSTagSize) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 20, weight: .bold))

            ForEach(cases) { item in
                VStack(alignment: .leading, spacing: 6) {
                    Text(item.title)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.secondary)
                    card(for: item, size: size)
                }
            }
        }
    }

    private func card(for item: TagCase, size: MDSTagSize) -> some View {
        HStack(spacing: 16) {
            tagItem("Rect", item: item, size: size, shape: .rect)
            tagItem("Rect+Icon", item: item, size: size, shape: .rect, icon: .pinFilled)
            tagItem("Pill", item: item, size: size, shape: .pill)
            tagItem("Pill+Icon", item: item, size: size, shape: .pill, icon: .pinFilled)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .systemGroupedBackground),
                    in: RoundedRectangle(cornerRadius: 12))
    }

    private func tagItem(_ description: String, item: TagCase, size: MDSTagSize, shape: MDSTagShape, icon: MDSIcon? = nil) -> some View {
        VStack(spacing: 6) {
            MDSTagView("TAG", size: size, shape: shape, variant: item.variant, style: item.style, icon: icon)
            Text(description)
                .font(.system(size: 9))
                .foregroundStyle(MDSSemanticColor.Fg.Neutral.subtle)
        }
    }
}

#Preview {
    NavigationStack { TagCatalogView() }
}
