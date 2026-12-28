//
//  ActionButtonCatalogView.swift
//  MDSStoryBook
//

import SwiftUI
import MDS

struct ActionButtonCatalogView: View {

    private let variants: [(title: String, variant: MDSActionButtonVariant)] = [
        ("Primary", .primary),
        ("Secondary", .secondary),
        ("Danger", .danger),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                ForEach(variants, id: \.title) { item in
                    variantSection(title: item.title, variant: item.variant)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Action Button")
    }
}

extension ActionButtonCatalogView {
    private func sizes(for variant: MDSActionButtonVariant) -> [MDSActionButtonSize] {
        variant == .danger ? [.small, .medium, .large] : [.xsmall, .small, .medium, .large]
    }

    private func variantSection(title: String, variant: MDSActionButtonVariant) -> some View {
        let sizes = sizes(for: variant)
        let largest = sizes[sizes.count - 1]

        return VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 20, weight: .bold))

            row("Default") {
                ForEach(sizes, id: \.self) { size in
                    MDSActionButtonView(variant: variant, size: size, title: "Button", action: {})
                }
            }

            row("Disabled") {
                ForEach(sizes, id: \.self) { size in
                    MDSActionButtonView(variant: variant, size: size, title: "Button", action: {})
                }
            }
            .disabled(true)

            row("With Icon") {
                ForEach(sizes, id: \.self) { size in
                    MDSActionButtonView(
                        variant: variant,
                        size: size,
                        title: "Button",
                        prefixIcon: .plusOutlined,
                        suffixIcon: .chevronRightOutlined,
                        action: {}
                    )
                }
            }

            row("Full Width") {
                MDSActionButtonView(
                    variant: variant,
                    size: largest,
                    title: "Button",
                    prefixIcon: .plusOutlined,
                    suffixIcon: .chevronRightOutlined,
                    isFullWidth: true,
                    action: {}
                )
            }

            row("Icon Tint") {
                MDSActionButtonView(
                    variant: variant, size: largest, title: "automatic", prefixIcon: .googleColorFilled,
                    prefixIconTint: .automatic, action: {}
                )
                MDSActionButtonView(
                    variant: variant, size: largest, title: "original", prefixIcon: .googleColorFilled,
                    prefixIconTint: .original, action: {}
                )
                MDSActionButtonView(
                    variant: variant, size: largest, title: "bell auto", prefixIcon: .bellActiveFilled,
                    action: {}
                )
            }
        }
    }

    private func row<Content: View>(_ label: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 12, content: content)
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(MDSSemanticColor.Bg.Dim.default,
                            in: RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    NavigationStack { ActionButtonCatalogView() }
}
