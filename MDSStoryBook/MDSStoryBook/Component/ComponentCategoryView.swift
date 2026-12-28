//
//  ComponentCategoryView.swift
//  MDS
//

import SwiftUI

struct ComponentCategoryView: View {
    var body: some View {
        List(ComponentCategory.allCases) { category in
            NavigationLink(value: category) {
                Text(category.rawValue)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Component")
        .navigationDestination(for: ComponentCategory.self) { category in
            switch category {
            case .avatar: AvatarCatalogView()
            case .control: ControlCategoryView()
            case .chip: ChipCatalogView()
            case .button: ButtonCategoryView()
            case .tag: TagCatalogView()
            default: Text(category.rawValue)
            }
        }
    }
}
