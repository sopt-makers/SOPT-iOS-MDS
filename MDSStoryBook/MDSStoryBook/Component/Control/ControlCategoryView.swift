//
//  ControlCategoryView.swift
//  MDS
//

import SwiftUI
import MDS

enum ControlCategory: String, CaseIterable, Identifiable {
    case checkbox = "Checkbox"
    case toggle = "Toggle"
    case radioButton = "RadioButton"
    
    var id: Self { self }
}

struct ControlCategoryView: View {
    var body: some View {
        List(ControlCategory.allCases) { category in
            NavigationLink(value: category) {
                Text(category.rawValue)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Control")
        .navigationDestination(for: ControlCategory.self) { category in
            switch category {
            case .checkbox: CheckboxCatalogView()
            case .radioButton: RadioButtonCatalogView()
            case .toggle: ToggleCatalogView()
            default: Text(category.rawValue)
            }
        }
    }
}
