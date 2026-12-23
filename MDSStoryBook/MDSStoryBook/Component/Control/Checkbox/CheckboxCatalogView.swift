//
//  CheckboxCatalogView.swift
//  MDS
//

import SwiftUI
import MDS

struct CheckboxCatalogView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 40) {
                CheckboxSection(title: "Large", size: .large)
                CheckboxSection(title: "Small", size: .small)
            }
            .padding(20)
        }
        .background(Color(uiColor: .systemBackground))
        .navigationTitle("Checkbox")
    }
}

private struct CheckboxSection: View {
    private struct Item: Identifiable {
        let id: Int
        var isSelected: Bool
        var isDisabled: Bool
    }
    
    let title: String
    let size: MDSCheckboxSize
    
    @State private var items: [Item] = [
        Item(id: 0, isSelected: false, isDisabled: false),
        Item(id: 1, isSelected: true, isDisabled: false),
        Item(id: 2, isSelected: false, isDisabled: true),
        Item(id: 3, isSelected: true, isDisabled: true),
    ]
    
    private var selectedIndex: [Int] {
        items.filter(\.isSelected).map(\.id)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 40) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
            
            HStack {
                VStack(alignment: .leading, spacing: 16) {
                    ForEach($items) { $item in
                        MDSCheckboxView("Label", size: size, isSelected: $item.isSelected)
                            .disabled(item.isDisabled)
                    }
                    
                    Text("선택된 체크박스 index: \(selectedIndex.map{ String($0) }.joined(separator: ", "))")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundStyle(.white)
                }
                
                Spacer()
            }
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(MDSSemanticColor.Bg.Dim.default,
                        in: RoundedRectangle(cornerRadius: 12))
        }
        
    }
}
