//
//  RemoteImageView.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI
import Kingfisher

struct RemoteImageView: View {
    let url: URL?
    var contentMode: SwiftUI.ContentMode = .fill
    var placeholderURL: URL? = nil
    var fadesIn = true

    var body: some View {
        Group {
            if contentMode == .fill {
                Color(.imagePlaceholder)
                    .overlay { image }
                    .clipped()
            } else {
                image
            }
        }
        .accessibilityHidden(true)
    }

    private var image: some View {
        KFImage(url)
            .placeholder { placeholder }
            .loadDiskFileSynchronously()
            .fade(duration: fadesIn ? Constants.fadeDuration : .zero)
            .resizable()
            .aspectRatio(contentMode: contentMode)
    }

    @ViewBuilder
    private var placeholder: some View {
        if let placeholderURL {
            KFImage(placeholderURL)
                .loadDiskFileSynchronously()
                .resizable()
                .aspectRatio(contentMode: contentMode)
        } else {
            placeholderIcon
        }
    }

    private var placeholderIcon: some View {
        Image(systemName: AppImages.Symbols.imagePlaceholder)
            .font(.system(size: Constants.iconSize))
            .foregroundStyle(Color(.textSecondary))
    }
}

private enum Constants {
    static let fadeDuration: Double = 0.25
    static let iconSize: CGFloat = 24
}

#Preview {
    RemoteImageView(url: URL(string: "https://picsum.photos/id/10/600/450"))
        .frame(width: 180, height: 130)
        .clipShape(RoundedRectangle(cornerRadius: 14))
}
