//
//  ButtonCategoryView.swift
//  MDS
//

import SwiftUI
import MDS

enum ButtonCategory: String, CaseIterable, Identifiable {
    case action = "Action Button"
    case reaction = "Reaction Button"
    case floating = "Floating Button"
    case text = "Text Button"
    
    var id: Self { self }
}

struct ButtonCategoryView: View {
    var body: some View {
        List(ButtonCategory.allCases) { category in
            NavigationLink(value: category) {
                Text(category.rawValue)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Button")
        .navigationDestination(for: ButtonCategory.self) { category in
            switch category {
            case .action: ActionButtonCatalogView()
            case .reaction: ReactionButtonCatalogView()
            case .floating: FloatingButtonCatalogView()
            case .text: TextButtonCatalogView()
            }
        }
    }
}
