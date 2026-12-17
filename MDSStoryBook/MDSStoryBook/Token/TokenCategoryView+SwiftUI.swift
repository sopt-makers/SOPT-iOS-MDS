//
//  TokenCategoryView+SwiftUI.swift
//  MDSStoryBook
//
//  Created by 이나연 on 11/16/26.
//

import SwiftUI

struct TokenCategoryView: View {
    var body: some View {
        List(TokenCategory.allCases) { category in
            NavigationLink(value: category) {
                Text(category.rawValue)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Token")
        .navigationDestination(for: TokenCategory.self) { category in
            switch category {
            case .color: SemanticColorTokenView()
            case .typography: TypographyTokenView()
            case .baseTypography: BaseTypographyView()
            case .baseColor: BaseColorTokenView()
            default: Text(category.rawValue)
            }
        }
    }
}
