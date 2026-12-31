//
//  MDSToggleView.swift
//  MDS
//
//  Created by 최주리 on 12/30/26.
//

import SwiftUI

public struct MDSToggleView: View {
    
    @Environment(\.isEnabled) private var isEnabled
    
    private let size: MDSToggleSize
    @Binding private var isOn: Bool
    
    private var colorToken: MDSToggleColorToken<Color> {
        MDSToggleColorToken(isEnabled: isEnabled, isOn: isOn)
    }
    
    public init(isOn: Binding<Bool>, size: MDSToggleSize = .large) {
        self._isOn = isOn
        self.size = size
    }
    
    public var body: some View {
        Toggle(isOn: $isOn) { EmptyView() }
            .toggleStyle(MDSToggleStyle(size: size, colorToken: colorToken))
    }
}

private struct MDSToggleStyle: ToggleStyle {
    let size: MDSToggleSize
    let colorToken: MDSToggleColorToken<Color>

    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            Capsule()
                .fill(colorToken.track)
                .frame(width: size.width, height: size.height)
                .overlay(alignment: configuration.isOn ? .trailing : .leading) {
                    Circle()
                        .fill(colorToken.thumb)
                        .shadow(color: .black.opacity(0.1), radius: BaseRadius.Base.r2, y: 2)
                        .frame(width: size.thumbSize, height: size.thumbSize)
                        .padding(size.thumbPadding)
                }
                .animation(.easeInOut(duration: 0.2), value: configuration.isOn)
        }
        .buttonStyle(MDSNoEffectButtonStyle())
    }
}
