//
//  BaseColorTokenView+SwiftUI.swift
//  MDSStoryBook
//
//  Created by 이나연 on 12/3/26.
//

import SwiftUI

@_spi(MDSCatalog) import MDS

struct BaseColorTokenView: View {
    private let groups = SwiftUIBaseColorCatalogData.groups
    
    var body: some View {
        List {
            ForEach(groups, id: \.paletteName) { palette in
                Section {
                    ForEach(palette.entries, id: \.name) { entry in
                        BaseColorTokenRow(entry: entry)
                    }
                } header: {
                    Text(palette.paletteName)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Base Color")
    }
}

private struct BaseColorTokenRow: View {
    let entry: SwiftUIBaseColorCatalogEntry

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(entry.color)
                .overlay(
                    Circle().strokeBorder(Color(uiColor: .separator), lineWidth: 1)
                )
                .frame(width: 40, height: 40)

            Text(entry.name)
                .font(.system(size: 15, weight: .medium))
        }
        .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
        .alignmentGuide(.listRowSeparatorLeading) { _ in 0 }
    }
}
