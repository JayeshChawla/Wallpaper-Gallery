//
//  ProfileHeaderView.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct ProfileHeaderView: View {
    let user: AuthUser?

    var body: some View {
        VStack(spacing: 0) {
            ProfileAvatarView(user: user, size: Constants.avatarSize)
                .overlay {
                    Circle().strokeBorder(Color(.cardBackground), lineWidth: Constants.borderWidth)
                }
                .shadow(
                    color: .black.opacity(Constants.shadowOpacity),
                    radius: Constants.shadowRadius,
                    y: Constants.shadowY
                )

            Text(user?.name ?? "")
                .font(.system(size: Constants.nameSize, weight: .bold))
                .foregroundStyle(Color(.textPrimary))
                .padding(.top, Constants.nameTopPadding)

            Text(user?.email ?? "")
                .font(.system(size: Constants.emailSize))
                .foregroundStyle(Color(.textSecondary))
                .padding(.top, Constants.emailTopPadding)
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
    }
}

private enum Constants {
    static let avatarSize: CGFloat = 104
    static let borderWidth: CGFloat = 4
    static let shadowOpacity: Double = 0.10
    static let shadowRadius: CGFloat = 9
    static let shadowY: CGFloat = 6
    static let nameSize: CGFloat = 24
    static let nameTopPadding: CGFloat = 16
    static let emailSize: CGFloat = 15
    static let emailTopPadding: CGFloat = 4
}
