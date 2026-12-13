//
//  SemanticColorTokenView+SwiftUI.swift
//  MDS
//
//  Created by 이나연 on 12/3/26.
//

import SwiftUI

struct SemanticColorTokenView: View {
    private let sections = SwiftUIColorTokenDataSource.sections
    
    var body: some View {
        List {
            ForEach(sections, id: \.title) { section in
                Section {
                    ForEach(section.items, id: \.name) { item in
                        ColorTokenRow(token: item)
                    }
                } header: {
                    Text(section.title)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Semantic Color")
    }
}

private struct ColorTokenRow: View {
    let token: SwiftUIColorTokenItem

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(token.color)
                .overlay(
                    Circle().strokeBorder(Color(uiColor: .separator), lineWidth: 1)
                )
                .frame(width: 40, height: 40)

            Text(token.name)
                .font(.system(size: 15, weight: .medium))
                .lineLimit(1)
                .layoutPriority(1)
            
            Spacer()
            
            Text(token.baseTokenPath)
                .font(.system(size: 11, design: .monospaced))
                .foregroundStyle(.tertiary)
        }
        .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
        .alignmentGuide(.listRowSeparatorLeading) { _ in 0 }
    }
}
