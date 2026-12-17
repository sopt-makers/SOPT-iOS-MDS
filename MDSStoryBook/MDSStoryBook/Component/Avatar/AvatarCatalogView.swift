//
//  AvatarCatalogView.swift
//  MDS
//

import SwiftUI
import MDS

struct AvatarCatalogView: View {

    private struct AvatarCase: Identifiable {
        let title: String
        let hasStroke: Bool
        let hasImage: Bool
        let variant: MDSAvatarVariant
        var id: String { title }
    }

    private let cases: [AvatarCase] = [
        AvatarCase(title: "Fallback", hasStroke: false, hasImage: false, variant: .ghost),
        AvatarCase(title: "Fallback + Stroke", hasStroke: true, hasImage: false, variant: .ghost),
        AvatarCase(title: "Image", hasStroke: false, hasImage: true, variant: .ghost),
        AvatarCase(title: "Image + Stroke", hasStroke: true, hasImage: true, variant: .ghost),
        AvatarCase(title: "Subtle", hasStroke: false, hasImage: false, variant: .subtle),
        AvatarCase(title: "Subtle + Stroke", hasStroke: true, hasImage: false, variant: .subtle),
    ]

    private let sizes: [MDSAvatarSize] = MDSAvatarSize.allCases

    private let strokeColors: [Color] = [
        MDSSemanticColor.Stroke.Brand.default,
        MDSSemanticColor.Stroke.Brand.subtle,
        MDSSemanticColor.Stroke.Danger.default,
        MDSSemanticColor.Stroke.Information.subtle,
        MDSSemanticColor.Stroke.Neutral.default,
        MDSSemanticColor.Stroke.Neutral.ghost,
        MDSSemanticColor.Stroke.Neutral.inverse,
        MDSSemanticColor.Stroke.Neutral.subtle,
    ]

    private let sampleImageURL = URL(string: "https://picsum.photos/200")

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                ForEach(cases) { item in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(item.title)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(.secondary)
                        card(for: item)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Avatar")
    }
}

extension AvatarCatalogView {
    private func card(for item: AvatarCase) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            ForEach(Array(sizes.enumerated()), id: \.offset) { index, size in
                row(item: item, size: size, index: index)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(MDSSemanticColor.Bg.Dim.default,
                    in: RoundedRectangle(cornerRadius: 12))
    }

    private func row(item: AvatarCase, size: MDSAvatarSize, index: Int) -> some View {
        HStack(spacing: 16) {
            Text("\(Int(size.rawValue))pt")
                .font(.system(size: 12, weight: .medium).monospacedDigit())
                .foregroundStyle(MDSSemanticColor.Fg.Neutral.subtle)
                .frame(width: 40, alignment: .trailing)

            MDSAvatarView(size: size,
                          variant: item.variant,
                          imageURL: item.hasImage ? sampleImageURL : nil,
                          hasStroke: item.hasStroke,
                          strokeColor: strokeColors[index % strokeColors.count])

            Spacer()
        }
    }
}

#Preview {
    NavigationStack { AvatarCatalogView() }
}
