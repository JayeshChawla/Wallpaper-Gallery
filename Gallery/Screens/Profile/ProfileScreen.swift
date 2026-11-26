//
//  ProfileScreen.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct ProfileScreen: View {
    @Environment(AppViewModel.self) private var appViewModel
    @State private var isShowingLogoutAlert = false

    var body: some View {
        VStack(spacing: 0) {
            ProfileHeaderView(user: appViewModel.currentUser)
                .padding(.top, Constants.headerTopPadding)

            ProfileDetailsCard()
                .padding(.top, Constants.cardTopPadding)

            Spacer()

            LogoutButton {
                isShowingLogoutAlert = true
            }
        }
        .padding(.horizontal, Constants.horizontalPadding)
        .padding(.bottom, Constants.bottomPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color(.appBackground)
                .ignoresSafeArea()
        )
        .navigationTitle(AppStrings.Profile.title)
        .navigationBarTitleDisplayMode(.inline)
        .alert(AppStrings.Profile.logOutAlertTitle, isPresented: $isShowingLogoutAlert) {
            Button(AppStrings.Profile.cancel, role: .cancel) {}
            
            Button(AppStrings.Profile.logOut, role: .destructive) {
                appViewModel.signOut()
            }
        } message: {
            Text(AppStrings.Profile.logOutAlertMessage)
        }
    }
}

private enum Constants {
    static let horizontalPadding: CGFloat = 16
    static let bottomPadding: CGFloat = 16
    static let headerTopPadding: CGFloat = 32
    static let cardTopPadding: CGFloat = 28
    static let minimumGap: CGFloat = 24
    static let versionSize: CGFloat = 12
    static let versionTopPadding: CGFloat = 16
    static let versionKey = "CFBundleShortVersionString"
}

#Preview {
    NavigationStack {
        ProfileScreen()
    }
    .environment(AppViewModel())
}
