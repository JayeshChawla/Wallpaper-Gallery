//
//  ProfileAvatarView.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct ProfileAvatarView: View {
    let user: AuthUser?
    var size: CGFloat = Constants.defaultSize

    var body: some View {
        Circle()
            .fill(Color.accentColor.opacity(Constants.backgroundOpacity))
            .overlay { content }
            .frame(width: size, height: size)
            .clipShape(Circle())
    }

    @ViewBuilder
    private var content: some View {
        if let imageURL = user?.profileImageURL {
            RemoteImageView(url: imageURL)
        } else if let initials = user?.initials, !initials.isEmpty {
            Text(initials)
                .font(.system(size: size * Constants.textScale, weight: .bold))
                .foregroundStyle(Color.accentColor)
        } else {
            Image(systemName: AppImages.Symbols.person)
                .font(.system(size: size * Constants.textScale))
                .foregroundStyle(Color.accentColor)
        }
    }
}

private enum Constants {
    static let defaultSize: CGFloat = 36
    static let backgroundOpacity: Double = 0.15
    static let textScale: CGFloat = 0.38
}

#Preview {
    HStack(spacing: 16) {
        ProfileAvatarView(user: AuthUser(id: "1", name: "Abhi Sharma", email: "abhi@gmail.com", profileImageURL: nil), size: 64)
        ProfileAvatarView(user: nil, size: 64)
    }
}
