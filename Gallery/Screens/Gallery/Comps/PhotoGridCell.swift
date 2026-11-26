//
//  PhotoGridCell.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct PhotoGridCell: View {
    let photo: Photo

    var body: some View {
        VStack(alignment: .leading, spacing: Constants.spacing) {
            RemoteImageView(url: photo.thumbnailURL)
                .frame(maxWidth: .infinity)
                .frame(height: Constants.imageHeight)
                .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous))
            
            VStack(alignment: .leading, spacing: Constants.textSpacing) {
                Text(photo.author)
                    .font(.system(size: Constants.authorSize, weight: .semibold))
                    .foregroundStyle(Color(.textPrimary))
                    .lineLimit(Constants.lineLimit)
                
                Text(photo.sizeText)
                    .font(.system(size: Constants.sizeTextSize))
                    .foregroundStyle(Color(.textSecondary))
            }
            .padding(.horizontal, Constants.textHorizontalPadding)
        }
    }
}

private enum Constants {
    static let spacing: CGFloat = 8
    static let imageHeight: CGFloat = 128
    static let cornerRadius: CGFloat = 14
    static let textSpacing: CGFloat = 2
    static let authorSize: CGFloat = 14
    static let sizeTextSize: CGFloat = 12
    static let lineLimit = 1
    static let textHorizontalPadding: CGFloat = 2
}

#Preview {
    PhotoGridCell(
        photo: Photo(
            id: "10",
            author: "Paul Jarvis",
            width: 2500,
            height: 1667,
            url: "https://unsplash.com",
            downloadURL: "https://picsum.photos/id/10/2500/1667"
        )
    )
    .frame(width: 175)
    .padding()
}
