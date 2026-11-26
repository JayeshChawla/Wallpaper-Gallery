//
//  PhotoInfoCard.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct PhotoInfoCard: View {
    let photo: Photo

    var body: some View {
        VStack(alignment: .leading, spacing: Constants.textSpacing) {
            Text(photo.author)
                .font(.system(size: Constants.authorSize, weight: .bold))
                .foregroundStyle(.white)

            Text(photo.detailsText)
                .font(.system(size: Constants.detailsSize))
                .foregroundStyle(Color(.previewTextSecondary))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Constants.padding)
        .background(
            Color(.previewCard),
            in: RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
        )
        .accessibilityElement(children: .combine)
    }
}

private enum Constants {
    static let textSpacing: CGFloat = 4
    static let authorSize: CGFloat = 20
    static let detailsSize: CGFloat = 14
    static let padding: CGFloat = 20
    static let cornerRadius: CGFloat = 20
}
