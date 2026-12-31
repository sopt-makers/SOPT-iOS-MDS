//
//  MDSIcon+View.swift
//  MDS
//

import SwiftUI

extension MDSIcon {
    /// SwiftUI에서 아이콘을 `size` 크기의 정사각형 영역에 그립니다.
    /// `tint`가 `.automatic`이면 상위의 `foregroundStyle`을 따르고, `.original`이면 asset 원본 색상을 유지합니다.
    func view(size: CGFloat, tint: Tint = .automatic) -> some View {
        Image(uiImage: image)
            .renderingMode(tint == .original ? .original : .template)
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
    }
}
