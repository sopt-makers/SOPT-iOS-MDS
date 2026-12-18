//
//  MDSProfileImage.swift
//  MDS
//

import SwiftUI

struct MDSProfileImage: View {
    private let size: MDSAvatarSize
    private let imageURL: URL?
    private let placeholderTint: Color

    init(size: MDSAvatarSize, imageURL: URL? = nil, placeholderTint: Color) {
        self.size = size
        self.imageURL = imageURL
        self.placeholderTint = placeholderTint
    }

    var body: some View {
        AsyncImage(url: imageURL) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            Image(uiImage: MDSIcon.userFilled.image)
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .foregroundStyle(placeholderTint)
                .frame(width: size.rawValue / 2, height: size.rawValue / 2)
        }
    }
}
