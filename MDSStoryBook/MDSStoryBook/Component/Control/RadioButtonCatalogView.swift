//
//  RadioButtonCatalogView.swift
//  MDS
//

import MDS
import SwiftUI

struct RadioButtonCatalogView: View {
    @State private var smallSelectedIndex: Int = 0
    @State private var largeSelectedIndex: Int = 1
    
    var body: some View {
        ScrollView {
            VStack(spacing: 40) {
                RadioButtonSection("Small", size: .small, selectedIndex: $smallSelectedIndex)
                RadioButtonSection("Large", size: .large, selectedIndex: $largeSelectedIndex)
            }
            .padding(20)
        }
        .navigationTitle("RadioButton")
    }
}

private extension RadioButtonCatalogView {
    struct RadioButtonSection: View {
        let title: String
        let size: MDSRadioButtonSize
        
        @Binding private var selectedIndex: Int
        
        init(_ title: String, size: MDSRadioButtonSize, selectedIndex: Binding<Int>) {
            self.title = title
            self.size = size
            self._selectedIndex = selectedIndex
        }
        
        var body: some View {
            VStack(alignment: .leading, spacing: 40) {
                Text(title)
                    .font(.system(size: 20, weight: .bold))
                
                HStack {
                    VStack(alignment: .leading, spacing: 16) {
                        ForEach(0..<4, id: \.self) { index in
                            MDSRadioButtonView("Option \(index + 1)",
                                               isSelected: index == 3 || selectedIndex == index,
                                               size: size) {
                                selectedIndex = index
                            }
                            .disabled(index >= 2)
                        }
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
}
