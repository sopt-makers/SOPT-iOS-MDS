//
//  ToggleCatalogView.swift
//  MDSStoryBook
//

import SwiftUI
import MDS

struct ToggleCatalogView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 40) {
                ToggleSection(title: "Large", size: .large)
                ToggleSection(title: "Small", size: .small)
            }
            .padding(20)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Toggle")
    }
}

private struct ToggleSection: View {
    let title: String
    let size: MDSToggleSize

    @State private var isFirstOn = false
    @State private var isSecondOn = true

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 20, weight: .bold))

            HStack(spacing: 20) {
                toggleItem(isFirstOn ? "On" : "Off", isOn: $isFirstOn)
                toggleItem(isSecondOn ? "On" : "Off", isOn: $isSecondOn)
                toggleItem("Disabled Off", isOn: .constant(false))
                    .disabled(true)
                toggleItem("Disabled On", isOn: .constant(true))
                    .disabled(true)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(uiColor: .systemGroupedBackground),
                        in: RoundedRectangle(cornerRadius: 12))
        }
    }

    private func toggleItem(_ description: String, isOn: Binding<Bool>) -> some View {
        VStack(spacing: 6) {
            MDSToggleView(isOn: isOn, size: size)
                .accessibilityLabel("Toggle")
            Text(description)
                .font(.system(size: 9))
                .foregroundStyle(MDSSemanticColor.Fg.Neutral.subtle)
        }
    }
}

#Preview {
    NavigationStack { ToggleCatalogView() }
}
