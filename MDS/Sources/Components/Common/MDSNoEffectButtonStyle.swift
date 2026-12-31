//
//  MDSNoEffectButtonStyle.swift
//  MDS
//

import SwiftUI

/// press했을 때 반투명해지는 효과를 제거
struct MDSNoEffectButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
    }
}
