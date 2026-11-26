//
//  LoginScreen.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct LoginScreen: View {
    @State private var viewModel = LoginViewModel()
    
    @Environment(AppViewModel.self) private var appViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: .zero) {
            LoginImageStack()
                .padding(.top, Constants.stackTopPadding)

            Text(AppStrings.Login.title)
                .font(.system(size: Constants.titleSize, weight: .bold))
                .tracking(Constants.titleTracking)
                .foregroundStyle(Color(.textPrimary))

            Text(AppStrings.Login.subtitle)
                .font(.system(size: Constants.subtitleSize))
                .foregroundStyle(Color(.textSecondary))
                .padding(.top, Constants.subtitleTopPadding)

            Spacer(minLength: Constants.minimumGap)

            signInButton
        }
        .padding(.horizontal, Constants.horizontalPadding)
        .padding(.bottom, Constants.bottomPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(
            Color(.appBackground)
                .ignoresSafeArea()
        )
        .overlay {
            if viewModel.isSigningIn {
                signingInOverlay
            }
        }
        .alert(AppStrings.Login.error, isPresented: isShowingError) {
            Button(AppStrings.Common.ok, role: .cancel) {
                viewModel.dismissError()
            }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    private var signInButton: some View {
        GoogleLoginButton(isDisabled: viewModel.isSigningIn) {
            Task {
                if await viewModel.signIn() {
                    appViewModel.didSignIn()
                }
            }
        }
    }

    private var signingInOverlay: some View {
        ZStack {
            Color(.appBackground)
                .opacity(Constants.overlayOpacity)
                .ignoresSafeArea()
            
            LoaderView(text: AppStrings.Login.signingIn)
        }
    }

    private var isShowingError: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { isPresented in
                if !isPresented { viewModel.dismissError() }
            }
        )
    }
}

private enum Constants {
    static let horizontalPadding: CGFloat = 24
    static let bottomPadding: CGFloat = 16
    static let stackTopPadding: CGFloat = 24
    static let titleSize: CGFloat = 30
    static let titleTracking: CGFloat = -0.5
    static let subtitleSize: CGFloat = 16
    static let subtitleTopPadding: CGFloat = 12
    static let minimumGap: CGFloat = 24
    static let overlayOpacity: Double = 0.7
}

#Preview {
    LoginScreen()
        .environment(AppViewModel())
}
