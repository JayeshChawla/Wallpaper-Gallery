//
//  PhotoPreviewScreen.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct PhotoPreviewScreen: View {
    let photo: Photo

    @State private var isZoomed = false

    var body: some View {
        ZStack(alignment: .bottom) {
            Color(.previewBackground)
                .ignoresSafeArea()

            ZoomableImageView(
                url: photo.previewURL,
                placeholderURL: photo.thumbnailURL,
                isZoomed: $isZoomed
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()

            if !isZoomed {
                PhotoInfoCard(photo: photo)
                    .padding(.horizontal, Constants.cardHorizontalPadding)
                    .padding(.bottom, Constants.cardBottomPadding)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.easeInOut(duration: Constants.cardAnimationDuration), value: isZoomed)
        .navigationTitle(AppStrings.Preview.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbarBackground(Color(.previewBackground), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}

private enum Constants {
    static let cardHorizontalPadding: CGFloat = 16
    static let cardBottomPadding: CGFloat = 16
    static let cardAnimationDuration: Double = 0.25
}

#Preview {
    NavigationStack {
        PhotoPreviewScreen(
            photo: Photo(
                id: "10",
                author: "Paul Jarvis",
                width: 2500,
                height: 1667,
                url: "https://unsplash.com",
                downloadURL: "https://picsum.photos/id/10/2500/1667"
            )
        )
    }
}
